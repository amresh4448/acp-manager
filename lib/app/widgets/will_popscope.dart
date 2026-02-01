import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class WillPopScope extends StatelessWidget {
  final Widget child;
  Function? onWillPop = () async {
    return await showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            child: const Text('No'),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: const Text('Yes'),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  };

  WillPopScope({
    super.key,
    required this.child,
    this.onWillPop,
  });

  Future<bool> _onWillPop() async {
    if (onWillPop != null) {
      return await onWillPop!();
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: child,
    );
  }
}
