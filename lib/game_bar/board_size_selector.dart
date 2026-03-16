import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'board_size_selector_controller.dart';

class BoardSizeSelector extends StatelessWidget {
  final controller = Get.put(BoardSizeSelectorController());

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'גודל לוח:',
            style: textTheme.bodyMedium,
          ),
          Obx(() => _SizeControls(
            currentSize: controller.currentSize,
            onDecrement: controller.canDecrement ? controller.decrement : null,
            onIncrement: controller.canIncrement ? controller.increment : null,
          )),
        ],
      ),
    );
  }
}

class _SizeControls extends StatelessWidget {
  final int currentSize;
  final VoidCallback? onDecrement;
  final VoidCallback? onIncrement;

  const _SizeControls({
    required this.currentSize,
    this.onDecrement,
    this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: onDecrement,
          color: onDecrement != null ? Colors.teal : Colors.grey,
        ),
        SizedBox(
          width: 40,
          child: Text(
            '$currentSize',
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: onIncrement,
        ),
      ],
    );
  }
}