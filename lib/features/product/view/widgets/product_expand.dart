import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class ProductAccordion extends StatefulWidget {
  const ProductAccordion({
    required this.title,
    required this.child,
    super.key,
    this.initiallyExpanded = false,
  });

  final String title;
  final Widget child;
  final bool initiallyExpanded;

  @override
  State<ProductAccordion> createState() => _ProductAccordionState();
}

class _ProductAccordionState extends State<ProductAccordion>
    with SingleTickerProviderStateMixin {
  late final ValueNotifier<bool> _isExpandedNotifier;

  @override
  void initState() {
    super.initState();
    _isExpandedNotifier = ValueNotifier<bool>(widget.initiallyExpanded);
  }

  @override
  void dispose() {
    _isExpandedNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.toW, vertical: 6.toH),
      child: DecoratedBox(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.toR)),
        child: ValueListenableBuilder<bool>(
          valueListenable: _isExpandedNotifier,
          builder: (context, isExpanded, _) => Column(
            children: [
              /// Header
              InkWell(
                borderRadius: BorderRadius.circular(10.toR),
                onTap: () {
                  _isExpandedNotifier.value = !_isExpandedNotifier.value;
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.toW,
                    vertical: 14.toH,
                  ),
                  child: Row(
                    children: [
                      Text(
                        widget.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: const Icon(Icons.keyboard_arrow_down),
                      ),
                    ],
                  ),
                ),
              ),

              /// Content
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 250),
                crossFadeState: isExpanded
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                firstChild: Padding(
                  padding: EdgeInsets.only(
                    left: 16.toW,
                    right: 16.toW,
                    bottom: 16.toH,
                  ),
                  child: widget.child,
                ),
                secondChild: const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
