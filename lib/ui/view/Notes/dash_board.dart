import 'package:bloc_api/core/Model/Notes/get_notes.dart';
import 'package:bloc_api/core/bloc/get_note_bloc/notes_bloc.dart';
import 'package:bloc_api/ui/theme/app_theme.dart';
import 'package:bloc_api/ui/view/Notes/upload_notes.dart';
import 'package:bloc_api/ui/view/authentication/login_screen.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../core/service/shred_preferences.dart';
import '../../../core/service/urls.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const String _fallbackUserUuid =
      "acdf96be-ae8f-4647-8c22-314141ef716f";

  @override
  void initState() {
    super.initState();
    _fetchNotes();
  }

  Future<void> _fetchNotes() async {
    final storedUuid = Preferences.getString(Preferences.userUuid);
    final userUuid =
        (storedUuid != null && storedUuid.isNotEmpty) ? storedUuid : _fallbackUserUuid;
    BlocProvider.of<NotesBloc>(context).add(
      UserNotesEvent(
        url: Urls.getNotes,
        userUuid: userUuid,
      ),
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Are you sure you want to sign out of your account?"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Preferences.clear();
              Navigator.pushAndRemoveUntil(
                this.context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            style: FilledButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text("Log Out"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rawName = Preferences.getString(Preferences.userName)?.trim() ?? "";
    final firstName =
        rawName.isNotEmpty ? rawName.split(' ').first : "Student";
    final initial = firstName[0].toUpperCase();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppTheme.primary.withValues(alpha: 0.12),
              child: Text(
                initial,
                style: const TextStyle(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello, $firstName",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Text(
                  "Your study notes",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: "Log Out",
            onPressed: _confirmLogout,
            icon: const Icon(Icons.logout_rounded, color: AppTheme.textPrimary),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<NotesBloc, NotesState>(
          builder: (context, state) {
            if (state is NotesLoading || state is NotesInitial) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is NotesSuccess) {
              final items = state.getNotes.data?.data ?? [];
              if (items.isEmpty) {
                return _buildStateView(
                  icon: Icons.note_alt_outlined,
                  title: "No notes yet",
                  subtitle: "Tap 'Upload Note' below to share your first note.",
                );
              }
              return RefreshIndicator(
                onRefresh: _fetchNotes,
                color: AppTheme.primary,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _NoteCard(note: items[index]),
                ),
              );
            } else if (state is NotesFailed) {
              return _buildStateView(
                icon: Icons.cloud_off_rounded,
                title: "Couldn't load notes",
                subtitle: state.error,
                onRetry: _fetchNotes,
              );
            }
            return _buildStateView(
              icon: Icons.note_alt_outlined,
              title: "No notes found",
              subtitle: "Pull or tap retry to refresh.",
              onRetry: _fetchNotes,
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.to(() => const UploadNotes()),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        elevation: 2,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          "Upload Note",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildStateView({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onRetry,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36, color: AppTheme.primary),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text("Try Again"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primary,
                  side: const BorderSide(color: AppTheme.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  final Datum note;

  const _NoteCard({required this.note});

  @override
  Widget build(BuildContext context) {
    final title = (note.title != null && note.title!.trim().isNotEmpty)
        ? note.title!.trim()
        : "Untitled Note";
    final description = note.description?.trim() ?? "";
    final author = note.user?.name?.trim() ?? "Unknown";
    final role = note.user?.role?.trim() ?? "";
    final date = note.date?.trim() ?? "";
    final subjectTitle = note.subject?.title?.trim() ?? "";
    final streamTitle = note.stream?.title?.trim() ?? "";

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (subjectTitle.isNotEmpty || streamTitle.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (streamTitle.isNotEmpty)
                  _TagChip(
                    label: streamTitle,
                    bgColor: AppTheme.primary.withValues(alpha: 0.08),
                    textColor: AppTheme.primary,
                  ),
                if (subjectTitle.isNotEmpty)
                  _TagChip(
                    label: subjectTitle,
                    bgColor: AppTheme.secondary.withValues(alpha: 0.08),
                    textColor: AppTheme.secondary,
                  ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppTheme.textSecondary,
              ),
            ),
          ],
          if (note.imageFiles.isNotEmpty ||
              note.pdfFiles.isNotEmpty ||
              note.audioFiles.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 6,
              children: [
                if (note.imageFiles.isNotEmpty)
                  _AttachmentBadge(
                    icon: Icons.image_outlined,
                    count: note.imageFiles.length,
                    label: "Image",
                  ),
                if (note.pdfFiles.isNotEmpty)
                  _AttachmentBadge(
                    icon: Icons.picture_as_pdf_outlined,
                    count: note.pdfFiles.length,
                    label: "PDF",
                  ),
                if (note.audioFiles.isNotEmpty)
                  _AttachmentBadge(
                    icon: Icons.audiotrack_outlined,
                    count: note.audioFiles.length,
                    label: "Audio",
                  ),
              ],
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          Row(
            children: [
              const Icon(Icons.person_outline,
                  size: 16, color: AppTheme.textSecondary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  role.isNotEmpty ? "$author · $role" : author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              if (date.isNotEmpty) ...[
                const SizedBox(width: 8),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _TagChip({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

class _AttachmentBadge extends StatelessWidget {
  final IconData icon;
  final int count;
  final String label;

  const _AttachmentBadge({
    required this.icon,
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.textSecondary),
          const SizedBox(width: 4),
          Text(
            "$count $label${count > 1 ? 's' : ''}",
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
