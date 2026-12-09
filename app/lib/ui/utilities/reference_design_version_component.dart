import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_core/components/typography/carbon_annotated_text.dart';
import 'package:carbon_core/components/typography/carbon_label_text.dart';
import 'package:carbon_flutter_demo/l10n/app_localizations.dart';
import 'package:carbon_flutter_demo/ui/theme/theme_controller.dart';
import 'package:provider/provider.dart';

class ReferenceDesignVersionComponent extends StatelessWidget {
  final String version;

  const ReferenceDesignVersionComponent({super.key, required this.version});

  @override
  Widget build(BuildContext context) {
    ThemeController? themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );
    final paddingLarge = themeController.currentTheme
        .spaceScheme(context)
        .paddingBlockLarge;

    return Padding(
      padding: EdgeInsetsDirectional.all(paddingLarge),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: paddingLarge,
        runSpacing: paddingLarge / 2,
        children: [
          // Text wraps naturally without overflow
          CarbonLabelText(
            text: context.l10n.app_components_common_version_label,
            size: CarbonLabelTextSize.large,
            weight: CarbonTextWeight.strong,
            softWrap: true,
          ),
          // Tag stays compact and moves to next line if needed
          CarbonTag.text(
            label: version,
            appearance: CarbonTagAppearance.muted,
            status: Info(),
            size: CarbonTagSize.small,
          ),
        ],
      ),
    );
  }
}
