import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/progress_indicator/carbon_progress_indicator.dart';
import 'package:carbon_flutter_demo/ui/components/progress_indicator/progress_indicator_customization.dart';
import 'package:carbon_flutter_demo/ui/components/progress_indicator/progress_indicator_enum.dart';
import 'package:carbon_flutter_demo/ui/utilities/component/status_enum.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Utility class for `ProgressIndicatorCustomization`.
class ProgressIndicatorCustomizationUtils {
  /// Returns the background color based on the progress indicator status.
  static Color getProgressIndicatorStatusColor(
    BuildContext context,
    StatusEnum enumStatus,
  ) {
    final theme = CarbonTheme.of(context).colorScheme(context);
    final status = getStatus(enumStatus);

    switch (status) {
      case Neutral():
        return theme.contentDefault;
      case Accent():
        return theme.contentStatusAccent;
      case Positive():
        return theme.contentStatusPositive;
      case Info():
        return theme.contentStatusInfo;
      case Warning():
        return theme.contentStatusWarning;
      case Negative():
        return theme.contentStatusNegative;
    }
  }

  /// Maps the hierarchy enum to `CarbonIconStatus`.
  static CarbonIconStatus getStatus(StatusEnum status) {
    switch (status) {
      case StatusEnum.neutral:
        return Neutral();
      case StatusEnum.accent:
        return Accent();
      case StatusEnum.negative:
        return Negative();
      case StatusEnum.info:
        return Info();
      case StatusEnum.warning:
        return Warning();
      default:
        return Positive();
    }
  }

  /// Returns the OUDS progress indicator type corresponding to the selected enum.
  static CarbonProgressIndicatorType? getProgressType(
    ProgressIndicatorEnumType selectedType,
  ) {
    if (selectedType == ProgressIndicatorEnumType.determinate) {
      return CarbonProgressIndicatorType.determinate;
    } else if (selectedType == ProgressIndicatorEnumType.indeterminate) {
      return CarbonProgressIndicatorType.indeterminate;
    } else {
      return null;
    }
  }

  /// Parses the progress value from a percentage string (e.g. "75" for 75%)
  /// and returns the corresponding 0.0-1.0 fraction expected by the progress
  /// indicator widgets.
  static double getProgressValue(String percentage) {
    if (percentage.isEmpty) return 0.0;
    try {
      final value = double.parse(percentage);
      return value.clamp(0.0, 100.0) / 100.0; // Also clamp to valid range
    } catch (e) {
      debugPrint('Invalid progress value: $percentage');
      return 0.0;
    }
  }

  /// Returns the gap size used by the progress indicator.
  static CarbonProgressIndicatorGapSize getGapSize(
    ProgressIndicatorGapSizeEnum selectedGapSize,
  ) {
    return selectedGapSize == ProgressIndicatorGapSizeEnum.defaultSize
        ? CarbonProgressIndicatorGapSize.defaultSize
        : CarbonProgressIndicatorGapSize.small;
  }

  /// Returns the label alignment used by the progress indicator helper text.
  static CarbonProgressIndicatorHelperTextAlignment getHelperTextAlignment(
    ProgressIndicatorHelperTextAlignmentEnum selectedHelperTextAlignment,
  ) {
    switch (selectedHelperTextAlignment) {
      case ProgressIndicatorHelperTextAlignmentEnum.left:
        return CarbonProgressIndicatorHelperTextAlignment.start;
      case ProgressIndicatorHelperTextAlignmentEnum.center:
        return CarbonProgressIndicatorHelperTextAlignment.center;
      case ProgressIndicatorHelperTextAlignmentEnum.right:
        return CarbonProgressIndicatorHelperTextAlignment.end;
    }
  }

  /// Returns the progress alignment used by the progress indicator helper text.
  static CarbonProgressIndicatorHelperTextAlignment getProgressAlignment(
    ProgressIndicatorHelperTextAlignmentEnum selectedProgressAlignment,
  ) {
    switch (selectedProgressAlignment) {
      case ProgressIndicatorHelperTextAlignmentEnum.left:
        return CarbonProgressIndicatorHelperTextAlignment.start;
      case ProgressIndicatorHelperTextAlignmentEnum.center:
        return CarbonProgressIndicatorHelperTextAlignment.center;
      case ProgressIndicatorHelperTextAlignmentEnum.right:
        return CarbonProgressIndicatorHelperTextAlignment.end;
    }
  }

  /// Builds the [CarbonLinearProgressIndicatorHelperText] configured from the
  /// customization state, or `null` when neither the progress percentage nor
  /// the label should be displayed.
  static CarbonLinearProgressIndicatorHelperText? getLinearHelperText(
    ProgressIndicatorCustomizationState customizationState,
  ) {
    if (!customizationState.hasPercentage &&
        !customizationState.hasHelperText) {
      return null;
    }

    return CarbonLinearProgressIndicatorHelperText(
      progress: customizationState.hasPercentage,
      label: customizationState.hasHelperText
          ? customizationState.helperText
          : null,
      labelAlignment: getHelperTextAlignment(
        customizationState.selectedAlignment,
      ),
      progressAlignment: getProgressAlignment(
        customizationState.selectedProgressAlignment,
      ),
    );
  }

  /// Builds the [CarbonCircularProgressIndicatorHelperText] configured from the
  /// customization state, or `null` when neither the progress percentage nor
  /// the label should be displayed. Unlike the linear indicator, there is no
  /// alignment to compute — the circular helper text is always centered.
  static CarbonCircularProgressIndicatorHelperText? getCircularHelperText(
    ProgressIndicatorCustomizationState customizationState,
  ) {
    if (!customizationState.hasPercentage &&
        !customizationState.hasHelperText) {
      return null;
    }

    return CarbonCircularProgressIndicatorHelperText(
      progress: customizationState.hasPercentage,
      label: customizationState.hasHelperText
          ? customizationState.helperText
          : null,
    );
  }
}
