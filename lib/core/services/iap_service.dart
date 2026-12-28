import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../utils/env.dart';
import '../app_cache_service.dart';

/// Response model for Apple IAP Verification
class AppleIapVerifyResponse {
  final String status;
  final String? message;
  final Map<String, dynamic>? data;

  AppleIapVerifyResponse({
    required this.status,
    this.message,
    this.data,
  });

  factory AppleIapVerifyResponse.fromJson(Map<String, dynamic> json) {
    return AppleIapVerifyResponse(
      status: json['status']?.toString() ?? 'FAILED',
      message: json['message']?.toString(),
      data: json['data'] is Map<String, dynamic> ? json['data'] as Map<String, dynamic> : null,
    );
  }
}

/// Service to handle Apple In-App Purchase (StoreKit) integration for iOS
class IapService {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  // Exact product IDs as configured in App Store Connect
  static const Set<String> defaultProductIds = {
    '15days',
    '30days',
  };

  // Map of fetched ProductDetails by product ID
  final Map<String, ProductDetails> _products = {};
  Map<String, ProductDetails> get products => Map.unmodifiable(_products);

  // Active purchase context
  String? _pendingEntityId;
  String? _pendingContentType;
  int? _pendingDurationDays;

  // Callbacks for active purchase
  Function(PurchaseDetails, AppleIapVerifyResponse?)? _onSuccess;
  Function(String message)? _onFailure;
  Function()? _onPending;

  /// Map plan IDs (e.g. '15_days' or '15days') to StoreKit product ID ('15days', '30days')
  static String mapPlanIdToProductId(String planId) {
    final cleanId = planId.replaceAll('_', '').toLowerCase();
    if (cleanId == '15days' || cleanId == '15day' || cleanId == '15') {
      return '15days';
    }
    if (cleanId == '30days' || cleanId == '30day' || cleanId == '30') {
      return '30days';
    }
    return planId.replaceAll('_', '');
  }

  /// Initialize and start listening to the purchase stream
  void initialize({
    Function(PurchaseDetails, AppleIapVerifyResponse?)? onSuccess,
    Function(String message)? onFailure,
    Function()? onPending,
  }) {
    if (!kIsWeb && Platform.isIOS) {
      _onSuccess = onSuccess;
      _onFailure = onFailure;
      _onPending = onPending;

      _subscription?.cancel();
      _subscription = _inAppPurchase.purchaseStream.listen(
        _handlePurchaseUpdates,
        onDone: () => _subscription?.cancel(),
        onError: (error) {
          debugPrint('IapService purchaseStream error: $error');
          _onFailure?.call(error.toString());
        },
      );
    }
  }

  /// Set callbacks for a specific purchase transaction
  void setCallbacks({
    Function(PurchaseDetails, AppleIapVerifyResponse?)? onSuccess,
    Function(String message)? onFailure,
    Function()? onPending,
  }) {
    _onSuccess = onSuccess;
    _onFailure = onFailure;
    _onPending = onPending;
  }

  /// Check if In-App Purchases are available on device
  Future<bool> isAvailable() async {
    if (kIsWeb || !Platform.isIOS) return false;
    return await _inAppPurchase.isAvailable();
  }

  /// Query available StoreKit products from Apple
  Future<Map<String, ProductDetails>> fetchProducts([Set<String>? productIds]) async {
    if (kIsWeb || !Platform.isIOS) return {};

    final idsToQuery = productIds ?? defaultProductIds;
    try {
      final available = await _inAppPurchase.isAvailable();
      if (!available) {
        debugPrint('IapService: StoreKit not available');
        return {};
      }

      final ProductDetailsResponse response =
          await _inAppPurchase.queryProductDetails(idsToQuery);

      if (response.error != null) {
        debugPrint('IapService queryProductDetails error: ${response.error}');
      }

      if (response.notFoundIDs.isNotEmpty) {
        debugPrint('IapService products not found: ${response.notFoundIDs}');
      }

      _products.clear();
      for (var product in response.productDetails) {
        _products[product.id] = product;
        debugPrint(
            'IapService loaded product: ${product.id} - ${product.title} - ${product.price}');
      }
      return _products;
    } catch (e) {
      debugPrint('IapService error fetching products: $e');
      return {};
    }
  }

  /// Get localized price string for a product ID (e.g. '15days')
  String? getLocalizedPrice(String productId) {
    final mappedId = mapPlanIdToProductId(productId);
    return _products[mappedId]?.price;
  }

  /// Get ProductDetails for a product ID
  ProductDetails? getProduct(String productId) {
    final mappedId = mapPlanIdToProductId(productId);
    return _products[mappedId];
  }

  /// Initiate a consumable IAP purchase for a promotion package
  Future<bool> buyProduct({
    required String productId,
    required String entityId,
    required String contentType,
    required int durationDays,
    Function(PurchaseDetails, AppleIapVerifyResponse?)? onSuccess,
    Function(String message)? onFailure,
    Function()? onPending,
  }) async {
    if (kIsWeb || !Platform.isIOS) {
      onFailure?.call('In-App Purchases are only supported on iOS.');
      return false;
    }

    final mappedId = mapPlanIdToProductId(productId);
    ProductDetails? product = _products[mappedId];

    // If product details haven't been fetched yet, try fetching now
    if (product == null) {
      final fetched = await fetchProducts(defaultProductIds);
      product = fetched[mappedId];
    }

    if (product == null) {
      debugPrint('IapService: Product details for $mappedId not found.');
      onFailure?.call('Product details could not be loaded from App Store.');
      return false;
    }

    // Set transaction context & callbacks
    _pendingEntityId = entityId;
    _pendingContentType = contentType;
    _pendingDurationDays = durationDays;

    if (onSuccess != null) _onSuccess = onSuccess;
    if (onFailure != null) _onFailure = onFailure;
    if (onPending != null) _onPending = onPending;

    final purchaseParam = PurchaseParam(productDetails: product);

    try {
      final success = await _inAppPurchase.buyConsumable(
        purchaseParam: purchaseParam,
        autoConsume: true,
      );
      return success;
    } catch (e) {
      debugPrint('IapService buyProduct exception: $e');
      _onFailure?.call('Failed to start purchase: $e');
      return false;
    }
  }

  /// Handle updates coming from StoreKit purchaseStream
  void _handlePurchaseUpdates(List<PurchaseDetails> purchaseDetailsList) async {
    for (var purchaseDetails in purchaseDetailsList) {
      debugPrint(
          'IapService purchase update: ${purchaseDetails.productID} -> ${purchaseDetails.status}');

      switch (purchaseDetails.status) {
        case PurchaseStatus.pending:
          _onPending?.call();
          break;

        case PurchaseStatus.error:
          final errorMsg = purchaseDetails.error?.message ?? 'Purchase failed';
          debugPrint('IapService purchase error: $errorMsg');
          _onFailure?.call(errorMsg);
          if (purchaseDetails.pendingCompletePurchase) {
            await _inAppPurchase.completePurchase(purchaseDetails);
          }
          break;

        case PurchaseStatus.canceled:
          debugPrint('IapService purchase canceled by user');
          _onFailure?.call('Purchase was canceled.');
          if (purchaseDetails.pendingCompletePurchase) {
            await _inAppPurchase.completePurchase(purchaseDetails);
          }
          break;

        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _verifyAndCompletePurchase(purchaseDetails);
          break;
      }
    }
  }

  /// Verify transaction with Python FastAPI backend at POST /iap/apple/verify
  Future<void> _verifyAndCompletePurchase(PurchaseDetails purchaseDetails) async {
    try {
      final appCacheService = GetIt.instance<AppCacheService>();
      final token = appCacheService.getToken();

      if (token == null || token.isEmpty) {
        debugPrint('IapService: No access token found');
        _onFailure?.call('User not authenticated');
        return;
      }

      final receiptData =
          purchaseDetails.verificationData.serverVerificationData;
      final transactionId = purchaseDetails.purchaseID ?? '';
      final productId = purchaseDetails.productID;

      final dio = Dio();
      final verifyUrl = '${env.baseUrl.replaceAll('/api', '')}/iap/apple/verify';

      final requestData = {
        'receipt_data': receiptData,
        'product_id': productId,
        'transaction_id': transactionId,
        'entity_id': _pendingEntityId ?? '',
        'payment_for': (_pendingContentType ?? 'FEED').toUpperCase(),
        'duration_days': _pendingDurationDays ?? 15,
      };

      debugPrint('IapService verifying Apple transaction at: $verifyUrl');
      debugPrint('Request payload: $requestData');

      final response = await dio.post(
        verifyUrl,
        options: Options(
          headers: {
            'accept': 'application/json',
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
        data: requestData,
      );

      AppleIapVerifyResponse? verifyResponse;
      if (response.data != null) {
        verifyResponse = AppleIapVerifyResponse.fromJson(response.data);
      }

      final isSuccess = response.statusCode == 200 ||
          response.statusCode == 201 ||
          (verifyResponse != null &&
              (verifyResponse.status == 'SUCCESS' ||
                  verifyResponse.status == 'COMPLETED' ||
                  verifyResponse.status == 'ACTIVATED'));

      if (isSuccess) {
        debugPrint('IapService: Purchase verified successfully with backend!');
        // Complete purchase with StoreKit
        if (purchaseDetails.pendingCompletePurchase) {
          await _inAppPurchase.completePurchase(purchaseDetails);
        }
        _onSuccess?.call(purchaseDetails, verifyResponse);
      } else {
        debugPrint('IapService: Backend verification failed: ${response.statusCode}');
        // Try fallback to /payments/confirm if verify endpoint returned 404 or non-200
        final fallbackSuccess = await _fallbackPaymentConfirm(purchaseDetails);
        if (fallbackSuccess) {
          if (purchaseDetails.pendingCompletePurchase) {
            await _inAppPurchase.completePurchase(purchaseDetails);
          }
          _onSuccess?.call(purchaseDetails, verifyResponse);
        } else {
          _onFailure?.call(verifyResponse?.message ?? 'Payment verification failed');
        }
      }
    } catch (e) {
      debugPrint('IapService error during backend verification: $e');

      // Attempt fallback confirmation if primary endpoint threw DioException (e.g. 404)
      bool fallbackOk = false;
      try {
        fallbackOk = await _fallbackPaymentConfirm(purchaseDetails);
      } catch (_) {}

      if (fallbackOk) {
        if (purchaseDetails.pendingCompletePurchase) {
          await _inAppPurchase.completePurchase(purchaseDetails);
        }
        _onSuccess?.call(purchaseDetails, null);
      } else {
        _onFailure?.call('Failed to verify purchase with backend server.');
      }
    }
  }

  /// Fallback to existing /payments/confirm endpoint with method 'APPLE_IAP' if /iap/apple/verify is unavailable
  Future<bool> _fallbackPaymentConfirm(PurchaseDetails purchaseDetails) async {
    try {
      final appCacheService = GetIt.instance<AppCacheService>();
      final token = appCacheService.getToken();
      if (token == null || token.isEmpty) return false;

      final dio = Dio();
      final confirmUrl = '${env.baseUrl.replaceAll('/api', '')}/payments/confirm';

      final response = await dio.post(
        confirmUrl,
        options: Options(
          headers: {
            'accept': 'application/json',
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'transaction_id': purchaseDetails.purchaseID ?? '',
          'amount': purchaseDetails.productID == '30days' ? 299.0 : 149.0,
          'payment_for': (_pendingContentType ?? 'FEED').toUpperCase(),
          'details': {
            'razorpay_payment_id': purchaseDetails.purchaseID ?? '',
            'razorpay_order_id': purchaseDetails.productID,
            'razorpay_signature': purchaseDetails.verificationData.serverVerificationData,
            'method': 'APPLE_IAP',
          },
        },
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('IapService fallback confirmation error: $e');
      return false;
    }
  }

  /// Cancel active listeners and dispose service resources
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _onSuccess = null;
    _onFailure = null;
    _onPending = null;
  }
}
