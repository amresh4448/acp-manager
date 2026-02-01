import 'package:acp_manager/app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';




class AppScaffold extends StatelessWidget {
  final Widget body;
  final String? pageTitle;
  Gradient? linearGradient;
  final List<Widget>? action;
  final bool isLeading;
  AppScaffold({
    super.key,
    required this.body,
    this.pageTitle,
    this.linearGradient,
    this.action,
    this.isLeading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.amber
          // gradient: LinearGradient(
          //   colors: [Colors.purple, Colors.deepPurple],
          //   begin: Alignment.topLeft,
          //   end: Alignment.bottomRight,
          // ),
          ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        // bottomNavigationBar: Container(
        //   height: 55,
        //   child: AdWidget(
        //     ad: AdHelper.createBannerAd()..load(),
        //     key: UniqueKey(),
        //   ),
        // ),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(75),
          child: AppBar(
            actions: action,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: linearGradient ??
                    AppColors.gradient,
              ),
            ),
            automaticallyImplyLeading: false,
            elevation: 0,
            toolbarHeight: 75,
            centerTitle: true,
            title: Text(
              pageTitle.toString(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            
            leading:isLeading ?  SizedBox.shrink( ): GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.only(left: 4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.deepPurple,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        body: body,
      ),
    );
  }
}
