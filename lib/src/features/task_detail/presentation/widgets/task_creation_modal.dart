import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';
import 'package:taskflow/src/core/constants/app_sizes.dart';
import 'package:taskflow/src/core/constants/app_text_styles.dart';
import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/features/board/presentation/providers/board_provider.dart';
import 'package:taskflow/src/shared/models/user_model.dart';
import 'package:taskflow/src/core/constants/mock_users.dart';
import 'package:taskflow/src/shared/widgets/user_avatar.dart';

class TaskCreationModal extends ConsumerStatefulWidget {
  const TaskCreationModal({super.key});

  @override
  ConsumerState<TaskCreationModal> createState() => _TaskCreationModalState();
}

class _TaskCreationModalState extends ConsumerState<TaskCreationModal> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  TaskType _selectedType = TaskType.frontend;
  UserEntity _selectedAssignee = MockUsers.currentUser;
  
  @override
  void initState() {
    super.initState();
    _titleController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        side: const BorderSide(color: AppColors.surfaceElevated, width: 1),
      ),
      child: Container(
        width: 600, 
        padding: const EdgeInsets.all(AppSizes.s24),
        child: SingleChildScrollView( 
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Crear Nueva Tarea', style: AppTextStyles.h5.copyWith(color: AppColors.textPrimary)),
                  IconButton(
                    icon: const Icon(LucideIcons.x, size: 20, color: AppColors.textSecondary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.s24),

              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    _buildLabel('Título'),
                    const SizedBox(height: AppSizes.s8),
                    TextFormField(
                      controller: _titleController,
                      style: AppTextStyles.body1.copyWith(color: AppColors.textPrimary),
                      decoration: _buildInputDecoration('Ej: Implementar sistema de autenticación'),
                      validator: (value) => value?.isEmpty ?? true ? 'Requerido' : null,
                    ),
                    const SizedBox(height: AppSizes.s16),

                    
                    _buildLabel('Descripción'),
                    const SizedBox(height: AppSizes.s8),
                    TextFormField(
                      controller: _descController,
                      style: AppTextStyles.body2.copyWith(color: AppColors.textPrimary),
                      maxLines: 3,
                      decoration: _buildInputDecoration('Detalles de la tarea...'),
                    ),
                    const SizedBox(height: AppSizes.s16),

                    
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Asignar a'),
                              const SizedBox(height: AppSizes.s8),
                              _buildAssigneeDropdown(),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSizes.s16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Etiqueta'),
                              const SizedBox(height: AppSizes.s8),
                              Wrap(
                                spacing: AppSizes.s8,
                                runSpacing: AppSizes.s8,
                                children: TaskType.values.map((type) => _buildTypeChip(type)).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppSizes.s24),
                    
                    
                    _buildLabel('Adjuntos'),
                    const SizedBox(height: AppSizes.s8),
                    InkWell(
                      onTap: () {}, 
                      borderRadius: BorderRadius.circular(AppSizes.radiusM),
                      child: Container(
                        padding: const EdgeInsets.all(AppSizes.s16),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.surfaceElevated, style: BorderStyle.solid), 
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                          color: AppColors.background,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(LucideIcons.uploadCloud, size: 20, color: AppColors.textTertiary),
                            const SizedBox(width: AppSizes.s8),
                            Text('Click para subir archivos (Mock)', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSizes.s32),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: AppSizes.s12),
                  ElevatedButton(
                    onPressed: _handleCreate,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.tagDevOps,
                      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s24, vertical: AppSizes.s16),
                    ),
                    child: const Text('Crear Tarea', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textTertiary),
      filled: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.all(AppSizes.s12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM), borderSide: const BorderSide(color: AppColors.surfaceElevated)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM), borderSide: const BorderSide(color: AppColors.primaryPurple)),
    );
  }

  Widget _buildAssigneeDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(color: AppColors.surfaceElevated),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<UserEntity>(
          value: _selectedAssignee,
          isExpanded: true,
          dropdownColor: AppColors.surface,
          items: MockUsers.all.map((user) { 
            return DropdownMenuItem(
              value: user,
              child: Row(
                children: [
                  UserAvatar(initials: user.initials, size: 24, backgroundColor: user.color ?? AppColors.primaryPurple),
                  const SizedBox(width: AppSizes.s8),
                  Text(user.name, style: AppTextStyles.body2.copyWith(color: AppColors.textPrimary)),
                ],
              ),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) setState(() => _selectedAssignee = val);
          },
        ),
      ),
    );
  }

  Widget _buildTypeChip(TaskType type) {
    final isSelected = _selectedType == type;
    final tag = TaskTag.fromType(type);
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.s12, vertical: AppSizes.s4),
        decoration: BoxDecoration(
          color: isSelected ? tag.color.withValues(alpha: 0.2) : AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          border: Border.all(color: isSelected ? tag.color : Colors.transparent),
        ),
        child: Text(
          type.label,
          style: AppTextStyles.caption.copyWith(color: isSelected ? tag.color : AppColors.textSecondary),
        ),
      ),
    );
  }

  void _handleCreate() {
    if (_formKey.currentState!.validate()) {
      final newTask = TaskEntity.create(
        title: _titleController.text,
        description: _descController.text,
        type: _selectedType,
        assignee: _selectedAssignee,
        
      );
      
      ref.read(boardProvider.notifier).createTask(newTask);
      Navigator.of(context).pop();
    }
  }
}


