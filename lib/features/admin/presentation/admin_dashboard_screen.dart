import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../profile/bloc/profile_bloc.dart';
import 'all_services_list_admin_view.dart';
import 'banner_ads_screen.dart';
import 'requests_screen.dart';
import 'user_list_screen.dart';
import 'properties_list_view_screen.dart';
import 'companies_tabs_screen.dart';
import 'sales_tabs_screen.dart';
import 'admin_reels_screen.dart';
import 'services_verification_requests_screen.dart';
import 'manage_material_prices_screen.dart';
import 'reported_properties_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  static const String routeName = '/admin-dashboard';
  final bool isSeller;
  final bool isMarketing;

  const AdminDashboardScreen({
    super.key,
    this.isSeller = false,
    this.isMarketing = false,
  });

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const ProfileEvent.loadProfile());
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, List<Map<String, dynamic>>> categorizedItems = {
      'User Management': [
        {
          'title': 'Users',
          'icon': Icons.people_outline_rounded,
          'color': const Color(0xFF4F46E5),
          'route': '${UserListScreen.routeName}?role=user',
        },
        {
          'title': 'Admins',
          'icon': Icons.admin_panel_settings_outlined,
          'color': const Color(0xFF7C3AED),
          'route': '${UserListScreen.routeName}?role=admin',
        },
        {
          'title': 'Loan Team',
          'icon': Icons.storefront_outlined,
          'color': const Color(0xFF2563EB),
          'route': '${UserListScreen.routeName}?role=seller',
        },
        {
          'title': 'Interior Design Team',
          'icon': Icons.format_paint_outlined,
          'color': const Color(0xFF0D9488),
          'route': '${UserListScreen.routeName}?role=marketing',
        },
        {
          'title': 'User Feedbacks',
          'icon': Icons.feedback_outlined,
          'color': const Color(0xFFD97706),
          'route': '/feedback-list?isAdmin=true',
        },
      ],
      'Feeds': [
        {
          'title': 'Properties',
          'icon': Icons.home_work_outlined,
          'color': const Color(0xFF059669),
          'route': PropertiesListViewScreen.routeName,
        },
        {
          'title': 'Reported Posts',
          'icon': Icons.report_problem_outlined,
          'color': const Color(0xFFE11D48),
          'route': ReportedPropertiesScreen.routeName,
        },
        {
          'title': 'Reels',
          'icon': Icons.video_collection_outlined,
          'color': const Color(0xFF8B5CF6),
          'route': AdminReelsScreen.routeName,
        },
        {
          'title': 'Boosted Ads',
          'icon': Icons.rocket_launch_outlined,
          'color': const Color(0xFFEA580C),
          'route': BannerAdsScreen.routeName,
        },
      ],
      'Requests': [
        {
          'title': 'Requests',
          'icon': Icons.verified_user_outlined,
          'color': const Color(0xFF0284C7),
          'route': '${RequestsScreen.routeName}?category=Buy,Rent',
        },
        {
          'title': 'Home Loan Requests',
          'icon': Icons.account_balance_outlined,
          'color': const Color(0xFF4338CA),
          'route': '${RequestsScreen.routeName}?category=Loan',
        },
        {
          'title': 'Interior Design Requests',
          'icon': Icons.brush_outlined,
          'color': const Color(0xFFDB2777),
          'route': '${RequestsScreen.routeName}?category=Interior Design',
        },
      ],
      'Projects': [
        {
          'title': 'Sales / Projects',
          'icon': Icons.business_outlined,
          'color': const Color(0xFF7C3AED),
          'route': SalesTabsScreen.routeName,
        },
        {
          'title': 'Companies',
          'icon': Icons.domain_outlined,
          'color': const Color(0xFF0D9488),
          'route': CompaniesTabsScreen.routeName,
        },
      ],
      'Services': [
        {
          'title': 'Services',
          'icon': Icons.psychology_outlined,
          'color': const Color(0xFF0891B2),
          'route': AllServicesListAdminView.routeName,
        },
        {
          'title': 'Service Verifications',
          'icon': Icons.verified_outlined,
          'color': const Color(0xFF059669),
          'route': ServicesVerificationRequests.routeName,
        },
        {
          'title': 'Material Prices',
          'icon': Icons.currency_rupee,
          'color': const Color(0xFFD97706),
          'route': ManageMaterialPricesScreen.routeName,
        },
      ],
    };

    Map<String, List<Map<String, dynamic>>> displayItems = {};

    if (widget.isMarketing) {
      displayItems = {
        'Requests': categorizedItems['Requests']!
            .where((item) => item['title'] == 'Interior Design Requests')
            .toList(),
      };
    } else if (widget.isSeller) {
      displayItems = {
        'Requests': categorizedItems['Requests']!
            .where((item) => item['title'] == 'Home Loan Requests')
            .toList(),
      };
    } else {
      displayItems = categorizedItems;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => context.pop(),
          ),
        ),
        title: Text(
          widget.isMarketing
              ? 'Interior Design Dashboard'
              : widget.isSeller
                  ? 'Home Loans Dashboard'
                  : 'Admin Dashboard',
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF8F9FD),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        children: displayItems.entries.map((entry) {
          final String category = entry.key;
          final List<Map<String, dynamic>> items = entry.value;

          if (items.isEmpty) return const SizedBox.shrink();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(2, 16, 2, 10),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      category,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${items.length}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.9,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _buildDashboardTile(
                    context,
                    item['title'],
                    item['icon'],
                    item['color'],
                    item['route'],
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDashboardTile(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    String route,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.push(route),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black.withOpacity(0.04)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Center(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.1,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
