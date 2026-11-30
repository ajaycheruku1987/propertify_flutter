import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:propertify/features/feed/presentation/widgets/full_screen_image_viewer.dart';
import 'package:propertify/features/company/bloc/company_bloc.dart';
import 'package:propertify/features/company/models/my_company_response_model.dart';
import 'package:propertify/features/company/models/company_review_model.dart';
import 'package:propertify/features/profile/bloc/profile_bloc.dart';
import 'package:propertify/features/sales/bloc/sales_bloc.dart';
import 'package:propertify/features/sales/models/sales_model.dart';
import 'package:propertify/features/sales/presentation/sale_view_screen.dart';
import 'package:propertify/features/sales/presentation/sale_callback_requests_screen.dart';
import 'package:propertify/utils/common_widgets/common_custom_button.dart';
import 'package:propertify/core/service_locator.dart';
import 'package:propertify/core/app_cache_service.dart';
import 'package:propertify/utils/string_extensions.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:propertify/utils/custom_toast.dart';
import '../../../../utils/common_widgets/logo_placeholder.dart';
import '../../home/presentation/widgets/home_loan_widget.dart';
import '../../sales/presentation/create_sales.dart';
import 'create_company_screen.dart';

class MyCompanyScreen extends StatefulWidget {
  static const String routeName = '/my-company';
  final String userId;

  const MyCompanyScreen({super.key, required this.userId});

  @override
  State<MyCompanyScreen> createState() => _MyCompanyScreenState();
}

class _MyCompanyScreenState extends State<MyCompanyScreen> {
  final ScrollController _scrollController = ScrollController();
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    context.read<CompanyBloc>().add(
      CompanyEvent.getUserCompany(userId: widget.userId),
    );
    // Fetch sales projects for this user with pagination
    context.read<SalesBloc>().add(
      SalesEvent.getSalesProjectsByUserId(
        userId: widget.userId,
        page: 1,
        pageSize: 10,
      ),
    );

    // Setup scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      final salesState = context.read<SalesBloc>().state;
      if (!salesState.isLoading && salesState.hasMoreData) {
        final currentPage = (salesState.userSalesProjects?.meta?.page ?? 0) + 1;
        context.read<SalesBloc>().add(
          SalesEvent.getSalesProjectsByUserId(
            userId: widget.userId,
            page: currentPage,
            pageSize: 10,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompanyBloc, CompanyState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage &&
          current.errorMessage != null,
      listener: (context, state) {
        if (state.isSuccess &&
            state.errorMessage == 'Company deleted successfully') {
          context.read<SalesBloc>().add(const SalesEvent.reset());
          Navigator.of(context).pop();
          return;
        }
        if (state.errorMessage != null &&
            mounted &&
            !state.isSuccess &&
            !state.errorMessage!.toLowerCase().contains('not found')) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        final company = state.userCompany;

        if (company == null) {
          if (state.isLoading) {
            return const Scaffold(
              backgroundColor: Colors.white,
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () => Navigator.pop(context),
              ),
              title: const Text('Company Details'),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'No company data found',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<CompanyBloc>().add(
                      CompanyEvent.getUserCompany(userId: widget.userId),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        return Stack(
          children: [
            _buildContent(company),
            if (state.isLoading)
              Positioned(
                top: MediaQuery.of(context).padding.top + kToolbarHeight,
                left: 0,
                right: 0,
                child: const LinearProgressIndicator(),
              ),
          ],
        );
      },
    );
  }

  Widget _buildContent(MyCompanyResponseModel company) {
    final String? companyName = company.companyName;
    final String? category = company.category;
    final String? about = company.about;
    final String? address = company.address;
    final String? city = company.city;
    final String? state = company.state;
    final String? imageUrl = company.imageUrl;

    // Check if the current user is the owner
    final cacheService = serviceLocator<AppCacheService>();
    final profileState = context.read<ProfileBloc>().state;

    // Get identity from cache or active profile state
    final currentUserId =
        cacheService.customerAccountId ?? profileState.userProfile?.id;
    final currentUserPhone =
        cacheService.userPhone ?? profileState.userProfile?.phoneNumber;

    // Check ownership by ID or Phone Number
    final bool isMyCompany =
        (currentUserId != null &&
            (currentUserId == widget.userId ||
                currentUserId == company.userId)) ||
        (currentUserPhone != null &&
            currentUserPhone.isNotEmpty &&
            currentUserPhone == company.owner?.phoneNumber);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isMyCompany ? 'My Company' : 'Company Details',
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: isMyCompany
            ? [
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => _showDeleteDialog(context, company.id!),
                ),
              ]
            : null,
      ),
      bottomNavigationBar: isMyCompany
          ? Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: _buildActionButtons(),
              ),
            )
          : null,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Company Header
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 16),
                _buildCompanyHeader(company),
                const SizedBox(height: 24),

                // Call Requests Card
                if (isMyCompany) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildCallRequestsCard(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // GST Section
                if (company.gstNumber != null && company.gstNumber!.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _buildGstSection(company.gstNumber),
                  ),
                  const SizedBox(height: 16),
                ],

                // About Section
                if (about != null && about.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _buildAboutSection(about),
                  ),
                  const SizedBox(height: 16),
                ],

                // Address Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildAddressSection(address, city, state),
                ),
                const SizedBox(height: 16),

                // Sales Projects Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: Row(
                    children: [
                      const Text(
                        'Projects',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Sales Projects Grid
          BlocBuilder<SalesBloc, SalesState>(
            builder: (context, state) {
              final salesProjects = state.userSalesProjects?.salerecords ?? [];

              if (state.isLoading && salesProjects.isEmpty) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (salesProjects.isEmpty) {
                if (isMyCompany) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: AdSliderWidget(
                        title: 'Add your Project!',
                        caption: 'List your projects for\nsales',
                        onCreateRequest: () {
                          context.push(CreateSalesScreen.routeName);
                        },
                        createButtonText: 'Create Project',
                        showExploreDetailsButton: false,
                        backgroundImagePath:
                            'assets/images/create_company_banner.svg',
                      ),
                    ),
                  );
                } else {
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.0),
                      child: Center(
                        child: Text(
                          'No projects available',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ),
                    ),
                  );
                }
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverSafeArea(
                  top: false,
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index == salesProjects.length) {
                          // Loading indicator at the end
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return _buildProjectCard(salesProjects[index]);
                      },
                      childCount:
                          salesProjects.length +
                          (state.hasMoreData && state.isLoading ? 1 : 0),
                    ),
                  ),
                ),
              );
            },
          ),

          // Company Reviews Section (After Projects)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
              child: _buildReviewsSection(company, isMyCompany),
            ),
          ),

          // Bottom padding
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildCompanyHeader(MyCompanyResponseModel company) {
    return BlocBuilder<CompanyBloc, CompanyState>(
      builder: (context, state) {
        final double avgRating = state.companyAverageRating > 0
            ? state.companyAverageRating
            : (company.averageRating ?? 0.0);
        final int totalReviews = state.companyTotalReviews > 0
            ? state.companyTotalReviews
            : (company.totalReviews ?? state.companyReviews.length);

        final String? companyName = company.companyName;
        final String? category = company.category;
        final String? imageUrl = company.imageUrl;

        final hasFacebook =
            company.facebookUrl != null && company.facebookUrl!.isNotEmpty;
        final hasInstagram =
            company.instagramUrl != null && company.instagramUrl!.isNotEmpty;
        final hasTwitter =
            company.twitterUrl != null && company.twitterUrl!.isNotEmpty;
        final hasYoutube =
            company.youtubeUrl != null && company.youtubeUrl!.isNotEmpty;
        final hasWebsite =
            company.websiteUrl != null && company.websiteUrl!.isNotEmpty;

        return Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).primaryColor.withValues(alpha: 0.1),
                Theme.of(context).primaryColor.withValues(alpha: 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  // Company Logo
                  GestureDetector(
                    onTap: () {
                      if (imageUrl != null && imageUrl.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FullScreenImageViewer(
                              images: [imageUrl],
                              initialIndex: 0,
                            ),
                          ),
                        );
                      }
                    },
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: imageUrl != null && imageUrl.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 80,
                                  height: 80,
                                  color: Colors.grey[100],
                                ),
                                errorWidget: (context, url, error) =>
                                    const LogoPlaceholder(),
                              )
                            : const LogoPlaceholder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Company Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (companyName ?? 'Company Name').toTitleCase(),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            (category ?? 'Real Estate').toTitleCase(),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: Colors.amber[700],
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              avgRating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            if (totalReviews > 0) ...[
                              const SizedBox(width: 4),
                              Text(
                                '($totalReviews reviews)',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (hasFacebook || hasInstagram || hasTwitter || hasYoutube || hasWebsite) ...[
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (hasFacebook)
                      _socialIcon(
                        icon: FontAwesomeIcons.facebook,
                        color: const Color(0xFF1877F2),
                        onTap: () => _launchSocialUrl(company.facebookUrl!),
                      ),
                    if (hasInstagram)
                      _socialIcon(
                        icon: FontAwesomeIcons.instagram,
                        color: const Color(0xFFE4405F),
                        onTap: () => _launchSocialUrl(company.instagramUrl!),
                      ),
                    if (hasTwitter)
                      _socialIcon(
                        icon: FontAwesomeIcons.twitter,
                        color: const Color(0xFF1DA1F2),
                        onTap: () => _launchSocialUrl(company.twitterUrl!),
                      ),
                    if (hasYoutube)
                      _socialIcon(
                        icon: FontAwesomeIcons.youtube,
                        color: const Color(0xFFFF0000),
                        onTap: () => _launchSocialUrl(company.youtubeUrl!),
                      ),
                    if (hasWebsite)
                      _socialIcon(
                        icon: FontAwesomeIcons.globe,
                        color: Colors.blueGrey,
                        onTap: () => _launchSocialUrl(company.websiteUrl!),
                      ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _socialIcon({
    required dynamic icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.1),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: FaIcon(icon, color: color, size: 22),
        ),
      ),
    );
  }

  Future<void> _launchSocialUrl(String url) async {
    final Uri uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        CustomToast.showErrorToast(msg: 'Could not launch URL');
      }
    } catch (e) {
      CustomToast.showErrorToast(msg: 'Error launching URL');
    }
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 48,
            child: CommonCustomButton(
              onTap: () {
                context.push(CreateSalesScreen.routeName);
              },
              buttonLabel: 'Add Project',
              buttonColor: Theme.of(context).primaryColor,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 48,
            child: CommonCustomButton(
              onTap: () async {
                final currentCompany = context
                    .read<CompanyBloc>()
                    .state
                    .userCompany;
                // Reset submission status but keep userCompany if needed for the next screen
                // Actually initializeForEdit will set the necessary fields.
                context.read<CompanyBloc>().add(
                  const CompanyEvent.resetState(),
                );

                await context.push(
                  CreateCompanyScreen.routeName,
                  extra: currentCompany,
                );
                // No need to call getUserCompany here because CompanyBloc is shared
                // and userCompany is already updated upon success.
              },
              buttonLabel: 'Edit Company',
              buttonColor: Colors.white,
              labelColor: Theme.of(context).primaryColor,
              borderColor: Theme.of(context).primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutSection(String about) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 20,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(width: 8),
              const Text(
                'About Company',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            about,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressSection(String? address, String? city, String? state) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 20,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(width: 8),
              const Text(
                'Address',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (address != null && address.isNotEmpty) ...[
            Text(
              address,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              if (city != null && city.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    city,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              if (state != null && state.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    state,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGstSection(String? gstNumber) {
    if (gstNumber == null || gstNumber.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.verified_outlined,
                size: 20,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(width: 8),
              const Text(
                'GST Number',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            gstNumber,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(SaleRecord project) {
    return GestureDetector(
      onTap: () {
        context.push(SaleViewScreen.routeName, extra: project);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project Image
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child:
                    project.imageUrls != null && project.imageUrls!.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: project.imageUrls!.first,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: Colors.grey[100],
                        ),
                        errorWidget: (context, url, error) =>
                            const LogoPlaceholder(),
                      )
                    : const LogoPlaceholder(),
              ),
            ),
            // Project Details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (project.projectName ?? 'Untitled Project').toTitleCase(),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  if (project.propertyType != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        project.propertyType!,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                  if (project.city != null)
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 12,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            project.city!,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String companyId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Company'),
          content: const Text(
            'Are you sure you want to delete your company? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<CompanyBloc>().add(
                  CompanyEvent.deleteCompany(companyId: companyId),
                );
                Navigator.of(context).pop();
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCallRequestsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F4FE),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.phone_callback_rounded,
              color: Theme.of(context).primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Buyer Call Requests',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Check leads & unlocked buyer phone numbers',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _showCompanyProjectsForCallbacks(),
            icon: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showCompanyProjectsForCallbacks() {
    final salesState = context.read<SalesBloc>().state;
    final projects = salesState.userSalesProjects?.salerecords ?? [];

    if (projects.isEmpty) {
      CustomToast.showErrorToast(
        msg: 'No projects available to view callbacks.',
      );
      return;
    }

    if (projects.length == 1) {
      final proj = projects.first;
      if (proj.id != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SaleCallbackRequestsScreen(
              projectId: proj.id!,
              projectName: proj.projectName ?? 'Project',
            ),
          ),
        );
      }
      return;
    }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Project',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Choose a project to view its buyer call requests:',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: projects.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final proj = projects[index];
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: Colors.grey[200]!),
                    ),
                    title: Text(
                      proj.projectName ?? 'Untitled Project',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      proj.city ?? '',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: Theme.of(context).primaryColor,
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      if (proj.id != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SaleCallbackRequestsScreen(
                              projectId: proj.id!,
                              projectName: proj.projectName ?? 'Project',
                            ),
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewsSection(MyCompanyResponseModel company, bool isMyCompany) {
    return BlocBuilder<CompanyBloc, CompanyState>(
      builder: (context, state) {
        final reviews = state.companyReviews;
        final double avgRating = state.companyAverageRating > 0
            ? state.companyAverageRating
            : (company.averageRating ?? 0.0);
        final int totalReviews = state.companyTotalReviews > 0
            ? state.companyTotalReviews
            : (company.totalReviews ?? reviews.length);

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.rate_review_outlined,
                        size: 20,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Reviews & Ratings',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  if (!isMyCompany && company.id != null)
                    TextButton.icon(
                      onPressed: () =>
                          _showWriteReviewDialog(company.id!, state.myReview),
                      icon: Icon(
                        state.myReview != null ? Icons.edit : Icons.star,
                        size: 16,
                      ),
                      label: Text(
                        state.myReview != null ? 'Edit Review' : 'Write Review',
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: Theme.of(context).primaryColor,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              // Rating Overview Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          avgRating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        Row(
                          children: List.generate(
                            5,
                            (index) => Icon(
                              index < avgRating.floor()
                                  ? Icons.star_rounded
                                  : (index < avgRating && avgRating % 1 != 0)
                                      ? Icons.star_half_rounded
                                      : Icons.star_outline_rounded,
                              size: 16,
                              color: Colors.amber[700],
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalReviews ${totalReviews == 1 ? "review" : "reviews"}',
                          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        totalReviews > 0
                            ? 'See what buyers and investors say about this company.'
                            : 'No reviews yet. Be the first to leave a review for this company!',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              if (reviews.isNotEmpty) ...[
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 12),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviews.length > 3 ? 3 : reviews.length,
                  separatorBuilder: (_, __) => const Divider(height: 16),
                  itemBuilder: (context, index) {
                    final rev = reviews[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: Theme.of(context)
                                  .primaryColor
                                  .withValues(alpha: 0.1),
                              child: Text(
                                (rev.userName?.isNotEmpty == true
                                        ? rev.userName![0]
                                        : '?')
                                    .toUpperCase(),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                rev.userName ?? 'Anonymous User',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Row(
                              children: List.generate(
                                5,
                                (i) => Icon(
                                  i < (rev.rating ?? 0)
                                      ? Icons.star_rounded
                                      : Icons.star_outline_rounded,
                                  size: 14,
                                  color: Colors.amber[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (rev.reviewText?.isNotEmpty == true) ...[
                          const SizedBox(height: 6),
                          Text(
                            rev.reviewText!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[800],
                              height: 1.3,
                            ),
                          ),
                        ],
                        if (state.myReview != null &&
                            rev.id == state.myReview!.id) ...[
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton.icon(
                                onPressed: () => _showWriteReviewDialog(
                                  company.id!,
                                  state.myReview,
                                ),
                                icon: const Icon(Icons.edit, size: 14),
                                label: const Text('Edit'),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.blue,
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                ),
                              ),
                              const SizedBox(width: 16),
                              TextButton.icon(
                                onPressed: () {
                                  context.read<CompanyBloc>().add(
                                        CompanyEvent.deleteCompanyReview(
                                          companyId: company.id!,
                                          reviewId: state.myReview!.id!,
                                        ),
                                      );
                                },
                                icon: const Icon(Icons.delete, size: 14),
                                label: const Text('Delete'),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.red,
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _showWriteReviewDialog(
    String companyId,
    CompanyReviewModel? existingReview,
  ) {
    int selectedRating = existingReview?.rating ?? 5;
    final reviewTextController = TextEditingController(
      text: existingReview?.reviewText ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              top: 20,
              left: 20,
              right: 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  existingReview != null
                      ? 'Edit Your Review'
                      : 'Rate & Review Company',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => IconButton(
                        icon: Icon(
                          index < selectedRating
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: Colors.amber[700],
                          size: 36,
                        ),
                        onPressed: () {
                          setModalState(() {
                            selectedRating = index + 1;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: reviewTextController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText:
                        'Write your feedback or review about this builder/company...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      context.read<CompanyBloc>().add(
                            CompanyEvent.submitCompanyReview(
                              companyId: companyId,
                              rating: selectedRating,
                              reviewText: reviewTextController.text.trim(),
                            ),
                          );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      existingReview != null
                          ? 'Update Review'
                          : 'Submit Review',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
