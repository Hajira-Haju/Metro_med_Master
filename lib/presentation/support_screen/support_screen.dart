import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metro_med_grp/presentation/drawer_screen/controller/drawer_controller.dart';
import 'package:metro_med_grp/presentation/support_screen/widget/support_screen_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class AppInfoScreen extends StatelessWidget {
  AppInfoScreen({super.key});
  final drawerController = Get.find<DrawerControllers>();
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final widget = SupportScreenWidgets();
    return Scaffold(
      backgroundColor: Color(0xFF0b2240),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              leading: IconButton(
                onPressed: () {
                  drawerController.scaffoldKey.currentState!
                      .openDrawer(); // Navigate back
                },
                icon: Icon(Icons.menu),
              ),
              expandedHeight: 180,
              pinned: true,
              backgroundColor: Color(0xff0d3567),
              foregroundColor: Colors.white,
              elevation: 2,
              flexibleSpace: LayoutBuilder(
                builder: (context, constraints) {
                  bool isCollapsed =
                      constraints.biggest.height <= kToolbarHeight + 10;

                  return FlexibleSpaceBar(
                    centerTitle: true,
                    title: isCollapsed
                        ? Text(
                            'App Info',
                            style: TextStyle(color: Colors.white),
                          )
                        : null, // Hide title when expanded
                    collapseMode: CollapseMode.pin,
                    background: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 50,
                          color: Colors.blue.shade600,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'App Information',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            'Everything you need to know about this application',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Main content below SliverAppBar
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    widget.buildClientLogoSection(),
                    SizedBox(height: 30),
                    widget.buildAppInfoSection(),
                    SizedBox(height: 30),
                    widget.buildSupportSections(),
                    SizedBox(height: 30),
                    widget.buildCompanyFooter(),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
