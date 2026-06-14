import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

Future<T?> showCustomModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
  bool showDragHandle = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  builder: (context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
    child: Material(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDragHandle)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.toH),
                  child: Container(
                    width: 40.toW,
                    height: 4.toH,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2.toR),
                    ),
                  ),
                ),

              builder(context),
            ],
          ),
        ),
      ),
    ),
  ),
);
