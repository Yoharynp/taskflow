import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/shared/widgets/tag_chip.dart';
import 'package:taskflow/src/shared/widgets/user_avatar.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/src/features/board/presentation/providers/board_provider.dart';

class TaskDetailModal extends ConsumerStatefulWidget {
  final TaskEntity task;

  const TaskDetailModal({required this.task, super.key});

  @override
  ConsumerState<TaskDetailModal> createState() => _TaskDetailModalState();
}

class _TaskDetailModalState extends ConsumerState<TaskDetailModal> {
  late TextEditingController _descController;
  final TextEditingController _commentController = TextEditingController();
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _descController = TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    _descController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    if (_isEditing) {      final updated = widget.task.copyWith(description: _descController.text);
      ref.read(boardProvider.notifier).updateTask(updated);
    }
    setState(() => _isEditing = !_isEditing);
  }

  void _deleteTask() {    ref.read(boardProvider.notifier).deleteTask(widget.task.id);
    Navigator.of(context).pop();
  }

  void _addComment() {
    if (_commentController.text.isNotEmpty) {
      final updated = widget.task.copyWith(
        comments: [...widget.task.comments, _commentController.text],      );
      ref.read(boardProvider.notifier).updateTask(updated);
      _commentController.clear();
      setState(() {}); 

    }
  }
    TaskEntity get _currentTask {    final boardState = ref.read(boardProvider);
    if (boardState.hasValue) {
       for (final col in boardState.value!) {
         final found = col.tasks.where((t) => t.id == widget.task.id).firstOrNull;
         if (found != null) return found;
       }
    }
    return widget.task;
  }

  @override
  Widget build(BuildContext context) {    
    final task = _currentTask;

    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        side: const BorderSide(color: AppColors.surfaceElevated, width: 1),
      ),
      child: Container(
        width: 800,
        constraints: const BoxConstraints(maxHeight: 800),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, task),
            const Divider(color: AppColors.surfaceElevated, height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSizes.s24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMetaRow(task),
                    const SizedBox(height: AppSizes.s24),
                    _buildSectionHeader(LucideIcons.alignLeft, 'Descripción'),
                    const SizedBox(height: AppSizes.s12),
                    _buildDescriptionBox(task),
                    const SizedBox(height: AppSizes.s24),
                    _buildSectionHeader(LucideIcons.paperclip, 'Adjuntos (${task.attachmentCount})'),
                     const SizedBox(height: AppSizes.s12),
                    _buildAttachmentsGrid(task),
                    const SizedBox(height: AppSizes.s24),
                    _buildSectionHeader(LucideIcons.messageSquare, 'Comentarios (${task.commentCount})'),
                    const SizedBox(height: AppSizes.s12),
                    _buildCommentsSection(task),
                  ],
                ),
              ),
            ),
            const Divider(color: AppColors.surfaceElevated, height: 1),
            _buildFooter(context, task),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, TaskEntity task) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: AppTextStyles.h5.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: AppSizes.s16),
              Row(
                children: [
                  IconButton(
                    icon: Icon(_isEditing ? LucideIcons.check : LucideIcons.edit2, size: 20, color: _isEditing ? AppColors.primaryPurple : AppColors.textSecondary),
                    onPressed: _toggleEdit,
                    tooltip: _isEditing ? 'Guardar' : 'Editar',
                  ),
                  IconButton(
                    icon: const Icon(LucideIcons.x, color: AppColors.textSecondary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSizes.s12),
          Wrap(
            spacing: AppSizes.s8,
            runSpacing: AppSizes.s8,
            children: task.tags.map((tag) => TagChip(tag: tag)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaRow(TaskEntity task) {
     return Row(
      children: [
        const Icon(LucideIcons.user, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.s8),
        Text('Asignado a:', style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary)),
        const SizedBox(width: AppSizes.s12),
        UserAvatar(initials: task.assignee.initials, size: 24, backgroundColor: task.assignee.color ?? AppColors.primaryPurple),
        const SizedBox(width: AppSizes.s8),
        Text(task.assignee.name, style: AppTextStyles.body2.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
        const SizedBox(width: AppSizes.s32),
        const Icon(LucideIcons.paperclip, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.s8),
        Text('${task.attachmentCount}', style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary)),
        const SizedBox(width: AppSizes.s16),
        const Icon(LucideIcons.messageSquare, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.s8),
        Text('${task.commentCount}', style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.textPrimary),
        const SizedBox(width: AppSizes.s8),
        Text(title, style: AppTextStyles.body1.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildDescriptionBox(TaskEntity task) {
    if (_isEditing) {
      return TextFormField(
        controller: _descController,
        maxLines: 4,
        style: AppTextStyles.body2.copyWith(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: 'Añadir descripción...',
          hintStyle: const TextStyle(color: AppColors.textTertiary),
          filled: true,
          fillColor: AppColors.background,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM), borderSide: const BorderSide(color: AppColors.primaryPurple)),
        ),
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.s16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(color: AppColors.surfaceElevated),
      ),
      child: Text(
        task.description.isEmpty ? 'Sin descripción.' : task.description,
        style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary, height: 1.5),
      ),
    );
  }

  Widget _buildAttachmentsGrid(TaskEntity task) {
     if (task.attachments.isEmpty && task.attachmentCount == 0 && !_isEditing) return const Text('No adjuntos.', style: TextStyle(color: AppColors.textTertiary));
     final displayAttachments = task.attachments.isNotEmpty ? task.attachments : (task.attachmentCount > 0 ? ['doc_v1.pdf'] : []);
          
     return Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         if (displayAttachments.isNotEmpty)
         Wrap(
           spacing: AppSizes.s12,
           runSpacing: AppSizes.s12,
           children: displayAttachments.map((att) => Container(
             padding: const EdgeInsets.all(AppSizes.s8),
             decoration: BoxDecoration(
               color: AppColors.surfaceElevated.withValues(alpha: 0.5),
               borderRadius: BorderRadius.circular(AppSizes.radiusM),
               border: Border.all(color: AppColors.surfaceElevated),
             ),
             child: Row(
               mainAxisSize: MainAxisSize.min,
               children: [
                 const Icon(LucideIcons.paperclip, size: 14, color: AppColors.textSecondary),
                 const SizedBox(width: AppSizes.s4),
                 Text(att, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
               ],
             ),
           )).toList(),
         ),
         if (_isEditing)
           Padding(
             padding: const EdgeInsets.only(top: AppSizes.s12),
             child: OutlinedButton.icon(
               onPressed: () {                 final updated = task.copyWith(attachments: [...task.attachments, 'nuevo_archivo.png']);
                 ref.read(boardProvider.notifier).updateTask(updated);
               },
               icon: const Icon(LucideIcons.plus, size: 14),
               label: const Text('Adjuntar archivo (Mock)'),
             ),
           )
       ],
     );
  }

  Widget _buildCommentsSection(TaskEntity task) {
    return Column(
      children: [
        if (task.comments.isNotEmpty)
          ...task.comments.map((comment) => Padding(
            padding: const EdgeInsets.only(bottom: AppSizes.s12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSizes.s12),
              decoration: BoxDecoration(
                color: AppColors.background.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
                border: Border.all(color: AppColors.surfaceElevated),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [                   const SizedBox(width: AppSizes.s8),
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(task.assignee.name, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                         const SizedBox(height: AppSizes.s4),
                         Text(comment, style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary)),
                       ],
                     ),
                   )
                ],
              ),
            ),
          )),
          
        const SizedBox(height: AppSizes.s12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _commentController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Escribe un comentario...',
                  hintStyle: const TextStyle(color: AppColors.textTertiary),
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM), borderSide: const BorderSide(color: AppColors.surfaceElevated)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.s16, vertical: AppSizes.s12),
                ),
              ),
            ),
            const SizedBox(width: AppSizes.s12),
            ElevatedButton(
              onPressed: _addComment,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16, vertical: AppSizes.s16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM)),
              ),
              child: const Icon(LucideIcons.send, size: 18, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, TaskEntity task) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.s24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () {
               showDialog(context: context, builder: (ctx) => AlertDialog(
                 title: const Text('¿Eliminar Tarea?'),
                 content: const Text('Esta acción no se puede deshacer.'),
                 actions: [
                   TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
                   TextButton(onPressed: () { Navigator.pop(ctx); _deleteTask(); }, child: const Text('Eliminar', style: TextStyle(color: Colors.red))),
                 ],
               ));
            },
            icon: const Icon(LucideIcons.trash2, size: 16),
            label: const Text('Eliminar Tarea'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.tagBug,
              backgroundColor: AppColors.tagBug.withValues(alpha: 0.1),
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16, vertical: AppSizes.s12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.s24, vertical: AppSizes.s12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM)),
            ),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
