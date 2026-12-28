import 'dart:io';

import 'package:bloc_api/core/bloc/upload_notes_bloc/note_upload_bloc.dart';
import 'package:bloc_api/core/service/shred_preferences.dart';
import 'package:bloc_api/ui/theme/app_theme.dart';
import 'package:file_picker/file_picker.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/bloc/subject_bloc/subject_bloc.dart';
import '../../../core/service/urls.dart';
import '../../widget/common_button.dart';
import '../../widget/common_snackbar.dart';
import '../../widget/common_textfield.dart';
import 'dash_board.dart';

class UploadNotes extends StatefulWidget {
  const UploadNotes({super.key});

  @override
  State<UploadNotes> createState() => _UploadNotesState();
}

class _UploadNotesState extends State<UploadNotes> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController subjectsController = TextEditingController();

  final ImagePicker imagePicker = ImagePicker();
  File? imageFile;
  File? audioFile;
  File? pdfFile;
  String? subjectUuid;

  @override
  void initState() {
    super.initState();
    BlocProvider.of<SubjectBloc>(context).add(UserSubjectEvent(
      url: Urls.subject,
      uuid: Preferences.getString(Preferences.streamUuid) ?? "",
    ));
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    subjectsController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => imageFile = File(pickedFile.path));
    }
  }

  Future<void> _pickAudio() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'mp4'],
    );
    if (result != null &&
        result.files.isNotEmpty &&
        result.files.first.path != null) {
      setState(() => audioFile = File(result.files.first.path!));
    }
  }

  Future<void> _pickPDF() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null &&
        result.files.isNotEmpty &&
        result.files.first.path != null) {
      setState(() => pdfFile = File(result.files.first.path!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload Note"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Note Details",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 12),
              CustomField(
                controller: subjectsController,
                label: "Subject",
                hint: "Select subject",
                prefixIcon: const Icon(Icons.menu_book_outlined,
                    color: AppTheme.textSecondary, size: 20),
                suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: AppTheme.textSecondary),
                readOnly: true,
                onTap: subjectBottomSheet,
              ),
              CustomField(
                controller: titleController,
                label: "Title",
                hint: "Enter note title",
                prefixIcon: const Icon(Icons.title_rounded,
                    color: AppTheme.textSecondary, size: 20),
                keyboardType: TextInputType.text,
              ),
              CustomField(
                controller: descriptionController,
                label: "Description",
                hint: "Write a brief description...",
                maxLines: 3,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 8),
              const Text(
                "ATTACHMENTS",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 12),
              _buildFilePickerCard(
                label: "Image File",
                fileName: imageFile?.path.split(Platform.pathSeparator).last,
                placeholder: "Tap to select an image",
                icon: Icons.image_outlined,
                onTap: _pickImage,
                onClear: imageFile != null
                    ? () => setState(() => imageFile = null)
                    : null,
              ),
              const SizedBox(height: 12),
              _buildFilePickerCard(
                label: "Audio File",
                fileName: audioFile?.path.split(Platform.pathSeparator).last,
                placeholder: "Tap to select MP3 / MP4",
                icon: Icons.audiotrack_outlined,
                onTap: _pickAudio,
                onClear: audioFile != null
                    ? () => setState(() => audioFile = null)
                    : null,
              ),
              const SizedBox(height: 12),
              _buildFilePickerCard(
                label: "PDF Document",
                fileName: pdfFile?.path.split(Platform.pathSeparator).last,
                placeholder: "Tap to select a PDF",
                icon: Icons.picture_as_pdf_outlined,
                onTap: _pickPDF,
                onClear: pdfFile != null
                    ? () => setState(() => pdfFile = null)
                    : null,
              ),
              const SizedBox(height: 28),
              BlocConsumer<NoteUploadBloc, NoteUploadState>(
                listener: (context, state) {
                  if (state is NoteUploadSuccess) {
                    showSnackBar(
                      isError: false,
                      message: state.commonModel.message ??
                          "Note uploaded successfully",
                      context: context,
                    );
                    Get.offAll(() => const DashboardScreen());
                  } else if (state is NoteUploadFailed) {
                    showSnackBar(
                      isError: true,
                      message: state.error,
                      context: context,
                    );
                  }
                },
                builder: (context, state) {
                  return CustomBtn(
                    loading: state is NoteUploadLoading,
                    name: "Upload Note",
                    onTap: () {
                      if (titleController.text.trim().isEmpty ||
                          descriptionController.text.trim().isEmpty ||
                          subjectUuid == null ||
                          imageFile == null ||
                          pdfFile == null ||
                          audioFile == null) {
                        showSnackBar(
                          isError: true,
                          message: "Please fill all fields and select all files",
                          context: context,
                        );
                        return;
                      }
                      BlocProvider.of<NoteUploadBloc>(context).add(
                        UserUploadEvent(
                          url: Urls.uploadNotes,
                          body: {
                            "user_uuid":
                                Preferences.getString(Preferences.userUuid),
                            "subject_uuid": subjectUuid,
                            "title": titleController.text.trim(),
                            "description": descriptionController.text.trim(),
                            "image_file": imageFile!.path,
                            "pdf_file": pdfFile!.path,
                            "audio_file": audioFile!.path,
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilePickerCard({
    required String label,
    required String? fileName,
    required String placeholder,
    required IconData icon,
    required VoidCallback onTap,
    VoidCallback? onClear,
  }) {
    final hasFile = fileName != null && fileName.isNotEmpty;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: hasFile ? AppTheme.primary : AppTheme.border,
            width: hasFile ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: (hasFile ? AppTheme.primary : AppTheme.textSecondary)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: hasFile ? AppTheme.primary : AppTheme.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    hasFile ? fileName : placeholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: hasFile ? FontWeight.w600 : FontWeight.w400,
                      color: hasFile
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (onClear != null)
              IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded,
                    color: AppTheme.textSecondary, size: 20),
              )
            else
              const Icon(Icons.upload_file_rounded,
                  color: AppTheme.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }

  void subjectBottomSheet() {
    showModalBottomSheet(
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.55,
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 12, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Select Subject",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded,
                            color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Expanded(
                  child: BlocBuilder<SubjectBloc, SubjectState>(
                    builder: (context, state) {
                      if (state is SubjectLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is SubjectSuccess) {
                        final items = state.subject.data ?? [];
                        if (items.isEmpty) {
                          return const Center(
                            child: Text(
                              "No subjects found",
                              style: TextStyle(color: AppTheme.textSecondary),
                            ),
                          );
                        }
                        return ListView.separated(
                          itemCount: items.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (context, index) {
                            final name = items[index].title ?? "";
                            final uuid = items[index].uuid ?? "";
                            return ListTile(
                              title: Text(name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w500)),
                              trailing: subjectUuid == uuid
                                  ? const Icon(Icons.check_rounded,
                                      color: AppTheme.primary)
                                  : null,
                              onTap: () {
                                subjectsController.text = name;
                                subjectUuid = uuid;
                                Navigator.pop(context);
                              },
                            );
                          },
                        );
                      } else if (state is SubjectFailed) {
                        return const Center(
                          child: Text(
                            "Failed to load subjects",
                            style: TextStyle(color: AppTheme.textSecondary),
                          ),
                        );
                      }
                      return const Center(
                        child: Text(
                          "No subjects found",
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
