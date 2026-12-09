//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is distributed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

/// {@category File upload}
library;

import 'package:carbon_core/components/file_upload/internal/carbon_file_picker_stub.dart'
    if (dart.library.js_interop) 'package:carbon_core/components/file_upload/internal/carbon_file_picker_web.dart'
    as picker;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A file selected in [CarbonFileUpload].
class CarbonFileUploadFile {
  const CarbonFileUploadFile({
    required this.id,
    required this.name,
    required this.sizeBytes,
    this.mimeType = '',
    this.source,
  });

  final String id;
  final String name;
  final int sizeBytes;
  final String mimeType;
  final Object? source;
}

/// Carbon-styled file picker supporting single or multi-file selection and
/// local MIME/extension/size validation.
class CarbonFileUpload extends StatefulWidget {
  const CarbonFileUpload({
    super.key,
    this.title = 'Upload files',
    this.description = 'Select files from your device to add them here.',
    this.buttonLabel = 'Choose files',
    this.multiple = true,
    this.accept = const <String>[],
    this.maxFileSizeBytes,
    this.initialFiles = const <CarbonFileUploadFile>[],
    this.disabled = false,
    this.onBrowse,
    this.onFilesChanged,
    this.onFileRejected,
  });

  final String title;
  final String description;
  final String buttonLabel;
  final bool multiple;
  final List<String> accept;
  final int? maxFileSizeBytes;
  final List<CarbonFileUploadFile> initialFiles;
  final bool disabled;
  final Future<List<CarbonFileUploadFile>> Function()? onBrowse;
  final ValueChanged<List<CarbonFileUploadFile>>? onFilesChanged;
  final ValueChanged<String>? onFileRejected;

  @override
  State<CarbonFileUpload> createState() => _CarbonFileUploadState();
}

class _CarbonFileUploadState extends State<CarbonFileUpload> {
  late List<CarbonFileUploadFile> _files;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _files = List<CarbonFileUploadFile>.of(widget.initialFiles);
  }

  @override
  void didUpdateWidget(covariant CarbonFileUpload oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialFiles != oldWidget.initialFiles) {
      _files = List<CarbonFileUploadFile>.of(widget.initialFiles);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).fileUpload;
    final colors = theme.colorScheme(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.title,
          style: theme.typographyTokens
              .typeHeadingMedium(context)
              .copyWith(color: tokens.colorText),
        ),
        SizedBox(height: tokens.spaceGap),
        Text(
          widget.description,
          style: theme.typographyTokens
              .typeBodyDefaultMedium(context)
              .copyWith(color: tokens.colorTextSecondary),
        ),
        SizedBox(height: tokens.spacePadding),
        Container(
          padding: EdgeInsets.all(tokens.spacePadding),
          decoration: BoxDecoration(
            color: tokens.colorBg,
            border: Border.all(
              color: tokens.colorBorder,
              width: tokens.borderWidth,
            ),
            borderRadius: BorderRadius.circular(tokens.borderRadius),
          ),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: tokens.spacePadding,
            runSpacing: tokens.spaceGap,
            children: [
              Icon(Icons.upload_file, size: 20, color: tokens.colorIcon),
              Text(
                widget.multiple ? 'Choose one or more files' : 'Choose a file',
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(color: tokens.colorText),
              ),
              TextButton.icon(
                onPressed: widget.disabled ? null : _browse,
                icon: const Icon(Icons.attach_file),
                label: Text(widget.buttonLabel),
                style: TextButton.styleFrom(
                  backgroundColor: colors.actionEnabled,
                  foregroundColor: colors.textOnColor,
                ),
              ),
            ],
          ),
        ),
        if (widget.accept.isNotEmpty || widget.maxFileSizeBytes != null) ...[
          SizedBox(height: tokens.spaceGap),
          Text(
            _constraintDescription,
            style: theme.typographyTokens
                .typeLabelDefaultSmall(context)
                .copyWith(color: tokens.colorTextSecondary),
          ),
        ],
        if (_errorMessage != null) ...[
          SizedBox(height: tokens.spaceGap),
          Semantics(
            liveRegion: true,
            child: Text(
              _errorMessage!,
              style: theme.typographyTokens
                  .typeBodyDefaultMedium(context)
                  .copyWith(color: tokens.colorTextError),
            ),
          ),
        ],
        if (_files.isNotEmpty) ...[
          SizedBox(height: tokens.spacePadding),
          for (var index = 0; index < _files.length; index++)
            _buildFileRow(context, _files[index], index),
        ],
      ],
    );
  }

  Widget _buildFileRow(
    BuildContext context,
    CarbonFileUploadFile file,
    int index,
  ) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).fileUpload;

    return Container(
      constraints: const BoxConstraints(minHeight: 40),
      padding: EdgeInsets.symmetric(horizontal: tokens.spacePadding),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tokens.colorBorder)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.insert_drive_file_outlined,
            size: 20,
            color: tokens.colorIcon,
          ),
          SizedBox(width: tokens.spaceGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typographyTokens
                      .typeBodyDefaultMedium(context)
                      .copyWith(color: tokens.colorText),
                ),
                Text(
                  _formatSize(file.sizeBytes),
                  style: theme.typographyTokens
                      .typeLabelDefaultSmall(context)
                      .copyWith(color: tokens.colorTextSecondary),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove ${file.name}',
            onPressed: widget.disabled ? null : () => _removeFile(index),
            icon: const Icon(Icons.close),
            color: tokens.colorIcon,
          ),
        ],
      ),
    );
  }

  String get _constraintDescription {
    final details = <String>[];
    if (widget.accept.isNotEmpty) {
      details.add('Accepted: ${widget.accept.join(', ')}');
    }
    if (widget.maxFileSizeBytes case final maxSize?) {
      details.add('Maximum size: ${_formatSize(maxSize)}');
    }
    return details.join(' · ');
  }

  Future<void> _browse() async {
    setState(() => _errorMessage = null);
    try {
      final selected =
          await (widget.onBrowse?.call() ??
              picker.pickFiles(
                multiple: widget.multiple,
                accept: widget.accept,
              ));
      _addFiles(selected);
    } on UnsupportedError catch (error) {
      if (mounted) {
        setState(
          () => _errorMessage =
              error.message?.toString() ??
              'A file picker is not available on this platform.',
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = 'Files could not be selected. Try again.');
      }
    }
  }

  void _addFiles(List<CarbonFileUploadFile> selected) {
    if (!mounted || selected.isEmpty) return;
    final accepted = <CarbonFileUploadFile>[];
    final rejected = <String>[];
    for (final file in selected) {
      final reason = _rejectionReason(file);
      if (reason == null) {
        accepted.add(file);
      } else {
        rejected.add('${file.name}: $reason');
        widget.onFileRejected?.call('${file.name}: $reason');
      }
    }
    setState(() {
      _errorMessage = rejected.isEmpty ? null : rejected.join('\n');
      if (accepted.isNotEmpty) {
        _files = widget.multiple
            ? [..._files, ...accepted]
            : [accepted.first];
      }
    });
    if (accepted.isNotEmpty) {
      widget.onFilesChanged?.call(
        List<CarbonFileUploadFile>.unmodifiable(_files),
      );
    }
  }

  String? _rejectionReason(CarbonFileUploadFile file) {
    final maxSize = widget.maxFileSizeBytes;
    if (maxSize != null && file.sizeBytes > maxSize) {
      return 'exceeds the ${_formatSize(maxSize)} size limit';
    }
    if (widget.accept.isNotEmpty && !_matchesAccept(file)) {
      return 'file type is not accepted';
    }
    return null;
  }

  bool _matchesAccept(CarbonFileUploadFile file) {
    final name = file.name.toLowerCase();
    final type = file.mimeType.toLowerCase();
    return widget.accept.any((rule) {
      final normalized = rule.trim().toLowerCase();
      if (normalized.startsWith('.')) return name.endsWith(normalized);
      if (normalized.endsWith('/*')) {
        return type.startsWith(normalized.substring(0, normalized.length - 1));
      }
      return type == normalized;
    });
  }

  void _removeFile(int index) {
    final next = List<CarbonFileUploadFile>.of(_files)..removeAt(index);
    setState(() {
      _files = next;
      _errorMessage = null;
    });
    widget.onFilesChanged?.call(List<CarbonFileUploadFile>.unmodifiable(next));
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
