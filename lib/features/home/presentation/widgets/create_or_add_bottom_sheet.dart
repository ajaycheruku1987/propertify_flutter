import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:propertify/app.dart';
import 'package:propertify/l10n/app_localizations.dart';
import 'package:propertify/features/auth/presentation/auth_screen.dart';
import 'package:propertify/features/company/bloc/company_bloc.dart';
import 'package:propertify/features/company/presentation/gst_verification_screen.dart';
import 'package:propertify/features/home/bloc/home_bloc.dart';
import '../../../feed/bloc/feed_bloc.dart';
import '../../../create_post/presentation/create_post_screen.dart';
import '../../../profile/presentation/create_banner_ad.dart';
import '../../../reels/presentation/create_reel.dart';
import '../../../sales/presentation/create_sales.dart';
import 'package:propertify/utils/custom_toast.dart';

class CreateOrAddBottomSheet extends StatefulWidget {
  final int? activeTab;
  final int? bottomNavIndex;
  final bool initialShowAll;

  const CreateOrAddBottomSheet({
    super.key,
    this.activeTab,
    this.bottomNavIndex,
    this.initialShowAll = false,
  });

  static Future<void> show(
    BuildContext context, {
    int? activeTab,
    int? bottomNavIndex,
    bool initialShowAll = false,
  }) async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CreateOrAddBottomSheet(
        activeTab: activeTab,
        bottomNavIndex: bottomNavIndex,
        initialShowAll: initialShowAll,
      ),
    );
  }

  @override
  State<CreateOrAddBottomSheet> createState() => _CreateOrAddBottomSheetState();
}

class _CreateOrAddBottomSheetState extends State<CreateOrAddBottomSheet> {
  late bool _showAll;

  @override
  void initState() {
    super.initState();
    _showAll = widget.initialShowAll;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final widgets = _buildFilteredOptions(context, l10n);

    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  l10n.create,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),

              // Options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: widgets,
                ),
              ),

              const SizedBox(height: 16),

              // Toggle View All / Contextual
              TextButton(
                onPressed: () {
                  setState(() {
                    _showAll = !_showAll;
                  });
                },
                child: Text(
                  _showAll ? 'Show Contextual Options' : 'View All Create Options',
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFilteredOptions(BuildContext context, AppLocalizations l10n) {
    if (_showAll) {
      return _buildAllRows(context, l10n);
    }

    final bottomNav = widget.bottomNavIndex ?? 0;
    final tab = widget.activeTab ?? 0;

    List<Widget> cards = [];

    if (bottomNav == 1) {
      // Reels tab
      cards.add(_buildPostCard(context, l10n)); // or just reel
      cards.add(_buildReelCard(context, l10n));
    } else if (bottomNav == 3) {
      // Profile tab
      cards.add(_buildBannerAdCard(context, l10n));
    } else if (bottomNav == 0) {
      switch (tab) {
        case 0: // Feed tab
          cards.add(_buildPostCard(context, l10n));
          cards.add(_buildReelCard(context, l10n));
          cards.add(_buildBannerAdCard(context, l10n));
          break;
        case 1: // Projects tab
          cards.add(_buildProjectOrCompanyCard(context, l10n));
          break;
        case 2: // Requests tab
          // Commented out: Create Request
          // cards.add(_buildRequestCard(context, l10n));
          break;
        case 3: // Services tab
          // Commented out: Create Service
          // cards.add(_buildServiceCard(context, l10n));
          break;
        default:
          return _buildAllRows(context, l10n);
      }
    } else {
      return _buildAllRows(context, l10n);
    }

    // Group cards into rows of 2
    List<Widget> rows = [];
    for (int i = 0; i < cards.length; i += 2) {
      if (i > 0) {
        rows.add(const SizedBox(height: 12));
      }
      final first = cards[i];
      final second = (i + 1 < cards.length) ? cards[i + 1] : null;
      rows.add(
        Row(
          children: [
            Expanded(child: first),
            const SizedBox(width: 12),
            Expanded(child: second ?? const SizedBox.shrink()),
          ],
        ),
      );
    }
    return rows;
  }

  List<Widget> _buildAllRows(BuildContext context, AppLocalizations l10n) {
    return [
      // First Row
      Row(
        children: [
          Expanded(child: _buildPostCard(context, l10n)),
          const SizedBox(width: 12),
          Expanded(child: _buildReelCard(context, l10n)),
        ],
      ),
      const SizedBox(height: 12),
      // Second Row
      Row(
        children: [
          Expanded(child: _buildBannerAdCard(context, l10n)),
          const SizedBox(width: 12),
          Expanded(child: _buildProjectOrCompanyCard(context, l10n)),
        ],
      ),
      // // Commented out: Create Service and Create Request options
      // const SizedBox(height: 12),
      // Row(
      //   children: [
      //     Expanded(child: _buildServiceCard(context, l10n)),
      //     const SizedBox(width: 12),
      //     Expanded(child: _buildRequestCard(context, l10n)),
      //   ],
      // ),
    ];
  }

  Widget _buildPostCard(BuildContext context, AppLocalizations l10n) {
    return _buildOptionCard(
      context: context,
      icon: 'assets/icons/post.svg',
      title: l10n.createPost,
      subtitle: l10n.shareProperties,
      color: Theme.of(context).primaryColor,
      onTap: () async {
        Navigator.pop(context);
        await context.push(CreatePostScreen.routeName);
        navigationKey.currentContext?.read<FeedBloc>().add(
          const FeedEvent.getFeedsEvent(offset: 0),
        );
      },
    );
  }

  Widget _buildReelCard(BuildContext context, AppLocalizations l10n) {
    return _buildOptionCard(
      context: context,
      icon: 'assets/icons/reel.svg',
      title: l10n.createReel,
      subtitle: l10n.showcaseProperties,
      color: Theme.of(context).primaryColor,
      onTap: () async {
        Navigator.pop(context);
        await context.push(CreateReelScreen.routeName);
      },
    );
  }

  // Commented out: Create Service
  // Widget _buildServiceCard(BuildContext context, AppLocalizations l10n) {
  //   return _buildOptionCard(
  //     context: context,
  //     icon: 'assets/icons/agent.svg',
  //     title: l10n.registerAsAgent,
  //     subtitle: l10n.offerProfessionalServices,
  //     color: Theme.of(context).primaryColor,
  //     onTap: () async {
  //       Navigator.pop(context);
  //       await context.push(CreateServiceDetails.routeName);
  //     },
  //   );
  // }

  Widget _buildBannerAdCard(BuildContext context, AppLocalizations l10n) {
    return _buildOptionCard(
      context: context,
      icon: 'assets/icons/ads.svg',
      title: l10n.createBannerAd,
      subtitle: l10n.promoteBusiness,
      color: Theme.of(context).primaryColor,
      onTap: () {
        Navigator.pop(context);
        context.push(CreateBannerAdScreen.routeName);
      },
    );
  }

  // Commented out: Create Request
  // Widget _buildRequestCard(BuildContext context, AppLocalizations l10n) {
  //   return _buildOptionCard(
  //     context: context,
  //     icon: 'assets/icons/request.svg',
  //     title: l10n.createRequest,
  //     subtitle: l10n.findMatchNeeds,
  //     color: Theme.of(context).primaryColor,
  //     onTap: () {
  //       Navigator.pop(context);
  //       context.push(CreateRequestDetails.routeName);
  //     },
  //   );
  // }

  Widget _buildProjectOrCompanyCard(BuildContext context, AppLocalizations l10n) {
    return Builder(
      builder: (context) {
        final company = context.read<CompanyBloc>().state.myCompany;
        final hasCompany = company != null;
        final status = company?.gstVerificationStatus;

        if (hasCompany && status == 'pending') {
          return _buildOptionCard(
            context: context,
            iconData: Icons.av_timer_rounded,
            title: l10n.hours24,
            subtitle: l10n.canCreateAfter24,
            color: Colors.orange,
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.verificationWait24)),
              );
            },
          );
        } else if (hasCompany && status == 'rejected') {
          return _buildOptionCard(
            context: context,
            iconData: Icons.error_outline_rounded,
            title: l10n.gstRejected,
            subtitle: l10n.pleaseUpdateGst,
            color: Colors.red,
            onTap: () {
              Navigator.pop(context);
              CustomToast.showWarningToast(msg: 'Feature coming soon');
            },
          );
        } else if (hasCompany && (status == 'approved' || company.isVerified == true)) {
          return _buildOptionCard(
            context: context,
            icon: 'assets/icons/sales.svg',
            title: l10n.createProject,
            subtitle: l10n.listProjectsSales,
            color: Theme.of(context).primaryColor,
            onTap: () async {
              Navigator.pop(context);
              await context.push(CreateSalesScreen.routeName);
            },
          );
        } else if (hasCompany) {
          return _buildOptionCard(
            context: context,
            icon: 'assets/images/gst_inreview.svg',
            title: l10n.verifyGst,
            subtitle: l10n.verifyCompanyGst,
            color: Theme.of(context).primaryColor,
            onTap: () async {
              Navigator.pop(context);
              context.push(
                '/verification-payment?type=gst&entityId=${company.id}&showSkip=false',
              );
            },
          );
        } else {
          return _buildOptionCard(
            context: context,
            icon: 'assets/images/my_company.svg',
            title: l10n.createCompany,
            subtitle: l10n.registerCompanyToCreate,
            color: Theme.of(context).primaryColor,
            onTap: () async {
              Navigator.pop(context);
              context.push(GstVerificationScreen.routeName);
            },
          );
        }
      },
    );
  }

  Widget _buildOptionCard({
    String? icon,
    IconData? iconData,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: () {
        if (!context.read<HomeBloc>().state.showAddButton) {
          context.push(AuthScreen.routeName);
          return;
        }
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null)
              SvgPicture.asset(icon, height: 24, color: color)
            else if (iconData != null)
              Icon(iconData, size: 24, color: color),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 9,
                color: color.withOpacity(0.7),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
