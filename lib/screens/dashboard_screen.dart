import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';
import '../widgets/banner_card.dart';
import '../widgets/projects_card.dart';
import '../widgets/top_creators_card.dart';
import '../widgets/performance_chart.dart';
import '../widgets/right_panel.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 650;
    final isTablet = screenWidth >= 650 && screenWidth < 1100;
    final isDesktop = screenWidth >= 1100;

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      drawer: isMobile
          ? Drawer(
              child: Sidebar(
                selectedIndex: _selectedNavIndex,
                onItemSelected: (i) {
                  setState(() => _selectedNavIndex = i);
                  Navigator.pop(context);
                },
              ),
            )
          : null,
      body: Row(
        children: [
          // Sidebar — only on desktop/tablet
          if (!isMobile)
            Sidebar(
              selectedIndex: _selectedNavIndex,
              onItemSelected: (i) => setState(() => _selectedNavIndex = i),
            ),

          // Main content
          Expanded(
            child: Column(
              children: [
                TopBar(
                  title: _getPageTitle(),
                  onMenuTap: isMobile
                      ? () => Scaffold.of(context).openDrawer()
                      : null,
                ),
                Expanded(
                  child: isDesktop
                      ? _buildDesktopLayout()
                      : _buildMobileTabletLayout(isTablet),
                ),
              ],
            ),
          ),

          // Right panel — only on desktop
          if (isDesktop)
            SizedBox(
              width: 240,
              child: const RightPanel(),
            ),
        ],
      ),
    );
  }

  String _getPageTitle() {
    const titles = ['Home', 'Employees', 'Attendance', 'Summary', 'Information'];
    return titles[_selectedNavIndex];
  }

  Widget _buildDesktopLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          const BannerCard(),
          const SizedBox(height: 20),
          // Projects + Creators row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(flex: 5, child: ProjectsCard()),
              const SizedBox(width: 20),
              const Expanded(flex: 5, child: TopCreatorsCard()),
            ],
          ),
          const SizedBox(height: 20),
          // Chart
          const PerformanceChart(),
        ],
      ),
    );
  }

  Widget _buildMobileTabletLayout(bool isTablet) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      child: Column(
        children: [
          const BannerCard(),
          const SizedBox(height: 16),
          if (isTablet)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Expanded(child: ProjectsCard()),
                SizedBox(width: 16),
                Expanded(child: TopCreatorsCard()),
              ],
            )
          else ...[
            const ProjectsCard(),
            const SizedBox(height: 16),
            const TopCreatorsCard(),
          ],
          const SizedBox(height: 16),
          const PerformanceChart(),
          const SizedBox(height: 16),
          // Right panel content inline on mobile/tablet
          const RightPanel(),
        ],
      ),
    );
  }
}
