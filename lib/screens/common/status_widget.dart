import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/utils/custom_loader.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:flutter/material.dart';

class LoaderWidget extends StatelessWidget {
  const LoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [CustomLoader()],
      ),
    );
  }
}

class MessageWidget extends StatelessWidget {
  final String message;

  const MessageWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: displayWidth(context) * 0.7,
            child: AppText(
              text: message,
              textAlign: TextAlign.center,
              styleType: TextStyleType.titleSmall,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
