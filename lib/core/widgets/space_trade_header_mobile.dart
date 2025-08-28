import 'package:flutter/material.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/gen/assets.gen.dart';

class SpaceTradeHeaderMobile extends StatelessWidget {
  final bool showBackButton;
  final String title;
  final String subtitle;
  final String? step;
  final String totalSteps;
  const SpaceTradeHeaderMobile({
    required this.title,
    required this.subtitle,
    this.showBackButton = true,
    this.step,
    this.totalSteps = '3',
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VerticalSpacing(14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Visibility(
                visible: showBackButton,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Assets.icons.svgs.arrowLeft.svg(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              Assets.images.pngs.goldlogo23x.image(width: 111, height: 30),
              SizedBox(),
            ],
          ),
        ),
        VerticalSpacing(14),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (step != null) ...[
                Text(
                  'Step ${step!}/$totalSteps',
                  style: context.textTheme.labelMedium,
                ),
                VerticalSpacing(4),
              ],
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              VerticalSpacing(4),
              Text(subtitle, style: context.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
