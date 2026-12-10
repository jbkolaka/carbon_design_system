/*
 * Software Name : Carbon Design System Flutter
 * SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * SPDX-License-Identifier: Apache-2.0
 *
 * This software is distributed under the Apache-2.0 license,
 * the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * or see the "LICENSE" file for more details.
 *
 * Software description: Flutter library of reusable graphical components for Android and iOS
 */

import 'package:carbon_theme_contract/theme/tokens/components/carbon_accordion_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_aiLabel_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_alertMessage_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_alert_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_badge_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_bar_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_breadcrumb_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_bulletList_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_buttonMono_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_button_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_card_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_checkbox_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chip_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_codeSnippet_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_containedList_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_contentSwitcher_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_dataTable_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_datePicker_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_divider_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_dropdown_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_fileUpload_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_icon_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_inlineLoading_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_inputTag_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_linkMono_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_link_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_listItem_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_list_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_loading_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_mdWriter_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_menu_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_modal_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_notification_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_pagination_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_pinCodeInput_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_popover_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_progressBar_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_progressIndicatorMono_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_progressIndicator_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_radioButton_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_resizeHandle_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_search_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_select_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_skeleton_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_slider_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_stepProgressIndicator_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_structuredList_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_switch_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_tabs_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_tag_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_textArea_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_textInput_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_tile_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_treeView_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_typography_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_uiShell_tokens.dart';

class CarbonComponentsTokens {
  final CarbonAccordionTokens accordion;
  final CarbonAiLabelTokens aiLabel;
  final CarbonAlertTokens alert;
  final CarbonAlertMessageTokens alertMessage;
  final CarbonBadgeTokens badge;
  final CarbonBarTokens bar;
  final CarbonBreadcrumbTokens breadcrumb;
  final CarbonBulletListTokens bulletList;
  final CarbonButtonTokens button;
  final CarbonButtonMonoTokens buttonMono;
  final CarbonCardTokens card;
  final CarbonChartTokens chart;
  final CarbonCheckboxTokens checkbox;
  final CarbonChipTokens chip;
  final CarbonCodeSnippetTokens codeSnippet;
  final CarbonContainedListTokens containedList;
  final CarbonContentSwitcherTokens contentSwitcher;
  final CarbonDataTableTokens dataTable;
  final CarbonDatePickerTokens datePicker;
  final CarbonDividerTokens divider;
  final CarbonDropdownTokens dropdown;
  final CarbonFileUploadTokens fileUpload;
  final CarbonIconTokens icon;
  final CarbonInlineLoadingTokens inlineLoading;
  final CarbonInputTagTokens inputTag;
  final CarbonLinkTokens link;
  final CarbonLinkMonoTokens linkMono;
  final CarbonListTokens list;
  final CarbonListItemTokens controlListItem;
  final CarbonLoadingTokens loading;
  final CarbonMdWriterTokens mdWriter;
  final CarbonMenuTokens menu;
  final CarbonModalTokens modal;
  final CarbonNotificationTokens notification;
  final CarbonPaginationTokens pagination;
  final CarbonPinCodeInputTokens pinCodeInput;
  final CarbonPopoverTokens popover;
  final CarbonProgressBarTokens progressBar;
  final CarbonProgressIndicatorTokens progressIndicator;
  final CarbonProgressIndicatorMonoTokens progressIndicatorMono;
  final CarbonRadioButtonTokens radioButton;
  final CarbonResizeHandleTokens resizeHandle;
  final CarbonSearchTokens search;
  final CarbonSelectTokens select;
  final CarbonSkeletonTokens skeleton;
  final CarbonSliderTokens slider;
  final CarbonStepProgressIndicatorTokens stepProgressIndicator;
  final CarbonStructuredListTokens structuredList;
  final CarbonSwitchTokens switchButton;
  final CarbonTabsTokens tabs;
  final CarbonTagTokens tag;
  final CarbonTextAreaTokens textArea;
  final CarbonTextInputTokens textInput;
  final CarbonTileTokens tile;
  final CarbonTreeViewTokens treeView;
  final CarbonTypographyTokens typography;
  final CarbonUiShellTokens uiShell;

  const CarbonComponentsTokens({
    required this.accordion,
    required this.aiLabel,
    required this.alert,
    required this.alertMessage,
    required this.badge,
    required this.bar,
    required this.breadcrumb,
    required this.bulletList,
    required this.button,
    required this.buttonMono,
    required this.card,
    required this.chart,
    required this.checkbox,
    required this.chip,
    required this.codeSnippet,
    required this.containedList,
    required this.contentSwitcher,
    required this.dataTable,
    required this.datePicker,
    required this.divider,
    required this.dropdown,
    required this.fileUpload,
    required this.icon,
    required this.inlineLoading,
    required this.inputTag,
    required this.link,
    required this.linkMono,
    required this.list,
    required this.controlListItem,
    required this.loading,
    required this.mdWriter,
    required this.menu,
    required this.modal,
    required this.notification,
    required this.pagination,
    required this.pinCodeInput,
    required this.popover,
    required this.progressBar,
    required this.progressIndicator,
    required this.progressIndicatorMono,
    required this.radioButton,
    required this.resizeHandle,
    required this.search,
    required this.select,
    required this.skeleton,
    required this.slider,
    required this.stepProgressIndicator,
    required this.structuredList,
    required this.switchButton,
    required this.tabs,
    required this.tag,
    required this.textArea,
    required this.textInput,
    required this.tile,
    required this.treeView,
    required this.typography,
    required this.uiShell,
  });
}
