import 'package:flutter/material.dart';
import '../responsive_helper.dart';

Future<T?> showCustomModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
  bool useSafeArea = true,
  bool showDragHandle = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
  ),
  builder: (context) {
    final content = Builder(builder: builder);

    return Material(
      color: Colors.transparent,
      child: Padding(
        padding: EdgeInsetsDirectional.only(bottom: 10.toH),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showDragHandle)
              Padding(
                padding: EdgeInsetsDirectional.symmetric(vertical: 10.toH),
                child: Container(
                  width: 40.toW,
                  height: 4.toH,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2.toR),
                  ),
                ),
              ),
            if (useSafeArea) SafeArea(child: content) else content,
          ],
        ),
      ),
    );
  },
);
