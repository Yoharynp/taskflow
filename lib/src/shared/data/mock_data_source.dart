import 'package:taskflow/src/features/board/domain/entities/task_entity.dart';
import 'package:taskflow/src/features/board/domain/entities/column_entity.dart';
import 'package:taskflow/src/shared/models/user_model.dart';

class MockDataSource {
  // Usuarios simulados
  static const UserEntity currentUser = UserEntity(
    id: 'user-1',
    name: 'John Doe',
    email: 'john.doe@taskflow.dev',
  );
  
  static const UserEntity user2 = UserEntity(
    id: 'user-2',
    name: 'Jane Smith',
    email: 'jane.smith@taskflow.dev',
  );
  
  static const UserEntity user3 = UserEntity(
    id: 'user-3',
    name: 'Mike Wilson',
    email: 'mike.wilson@taskflow.dev',
  );
  
  // Tareas de ejemplo (realistas para desarrolladores)
  static final List<TaskEntity> _mockTasks = [
    // BACKLOG
    TaskEntity(
      id: 'task-1',
      title: 'Investigar arquitectura de microservicios',
      description: 'Evaluar pros/contras de migrar a microservicios vs mantener monolito modular',
      status: TaskStatus.backlog,
      tags: [TaskTag.backend, TaskTag.feature],
      assignee: currentUser,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      comments: ['Buena idea', 'Revisar costos de infraestructura'],
    ),
    TaskEntity(
      id: 'task-2',
      title: 'Optimizar queries de base de datos',
      description: 'Identificar y optimizar las 10 queries más lentas según métricas de APM',
      status: TaskStatus.backlog,
      tags: [TaskTag.backend],
      assignee: user2,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      attachments: ['reporte_apm_junio.pdf'],
    ),
    TaskEntity(
      id: 'task-3',
      title: 'Refactorizar sistema de autenticación',
      description: 'Migrar de JWT a OAuth2 + Refresh Tokens',
      status: TaskStatus.backlog,
      tags: [TaskTag.backend, TaskTag.feature],
      assignee: user3,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      comments: ['Es urgente por seguridad', 'Podemos usar Auth0?', 'Si, es viable', 'Ok, procedan', 'Ya empece'],
      attachments: ['diagrama_auth.png', 'specs.doc'],
    ),
    
    TaskEntity(
      id: 'task-4',
      title: 'Implementar dark mode toggle',
      description: 'Agregar switch de tema con persistencia en localStorage',
      status: TaskStatus.todo,
      tags: [TaskTag.frontend, TaskTag.feature],
      assignee: currentUser,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      comments: ['Usar el provider de tema'],
    ),
    TaskEntity(
      id: 'task-5',
      title: 'Configurar CI/CD pipeline',
      description: 'Setup GitHub Actions para deploy automático a staging y prod',
      status: TaskStatus.todo,
      tags: [TaskTag.backend],
      assignee: user2,
      createdAt: DateTime.now().subtract(const Duration(hours: 18)),
      attachments: ['pipeline_v1.yml', 'secrets_template.env', 'deploy_script.sh'],
    ),
    TaskEntity(
      id: 'task-6',
      title: 'Diseñar componente de tabla editable',
      description: 'Agregar inline editing, sorting y filtrado',
      status: TaskStatus.todo,
      tags: [TaskTag.frontend, TaskTag.feature],
      assignee: user3,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      comments: ['Verificar accesibilidad', 'Necesitamos virtual scroll?'],
      attachments: ['mockup_tabla.fig'],
    ),
    
    // IN PROGRESS
    TaskEntity(
      id: 'task-9',
      title: 'Implementar sistema de notificaciones push',
      description: 'WebSockets + Service Workers para notificaciones en tiempo real',
      status: TaskStatus.inProgress,
      tags: [TaskTag.backend, TaskTag.frontend, TaskTag.feature],
      assignee: currentUser,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      comments: List.generate(12, (index) => 'Comentario de prueba $index'),
      attachments: ['ws_protocol.md', 'sw_config.js', 'icon.png', 'sound.mp3'],
    ),
    TaskEntity(
      id: 'task-10',
      title: 'Migrar a nueva versión de API',
      description: 'Actualizar endpoints de v1 a v2, mantener retrocompatibilidad',
      status: TaskStatus.inProgress,
      tags: [TaskTag.backend],
      assignee: user3,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      comments: List.generate(6, (index) => 'Update feedback $index'),
      attachments: ['api_v2_diff.json', 'migration_guide.md'],
    ),
    
    // IN REVIEW
    TaskEntity(
      id: 'task-11',
      title: 'Agregar logging estructurado',
      description: 'Implementar Winston/Pino con correlationIDs',
      status: TaskStatus.inReview,
      tags: [TaskTag.backend],
      assignee: user2,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      comments: ['Logs en formato JSON', 'Falta retention policy', 'Agregado log rotation', 'Listo para merge'],
      attachments: ['log_sample.json'],
    ),
    TaskEntity(
      id: 'task-12',
      title: 'Optimizar bundle size del frontend',
      description: 'Code splitting, lazy loading, tree shaking. Target: -30%',
      status: TaskStatus.inReview,
      tags: [TaskTag.frontend],
      assignee: currentUser,
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
      comments: ['Buen trabajo', 'Redujimos 35%', 'Merge request approved'],
    ),
    
    // COMPLETED
    TaskEntity(
      id: 'task-13',
      title: 'Setup monorepo con Nx',
      description: 'Configurar workspace para frontend, backend, y shared libs',
      status: TaskStatus.completed,
      tags: [TaskTag.backend, TaskTag.frontend],
      assignee: user3,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      comments: ['Setup inicial listo', 'Todo en orden', 'Docs actualizados'],
      attachments: ['nx_graph.png', 'README.md'],
    ),
  ];
  
  // Método para obtener columnas con sus tareas
  static List<ColumnEntity> getColumns() {
    return [
      ColumnEntity(
        id: 'col-1',
        title: 'Backlog',
        order: 0,
        status: TaskStatus.backlog,
        tasks: _mockTasks.where((t) => t.status == TaskStatus.backlog).toList(),
      ),
      ColumnEntity(
        id: 'col-2',
        title: 'Por Hacer',
        order: 1,
        status: TaskStatus.todo,
        tasks: _mockTasks.where((t) => t.status == TaskStatus.todo).toList(),
      ),
      ColumnEntity(
        id: 'col-3',
        title: 'En Progreso',
        order: 2,
        status: TaskStatus.inProgress,
        tasks: _mockTasks.where((t) => t.status == TaskStatus.inProgress).toList(),
      ),
      ColumnEntity(
        id: 'col-4',
        title: 'En Revisión',
        order: 3,
        status: TaskStatus.inReview,
        tasks: _mockTasks.where((t) => t.status == TaskStatus.inReview).toList(),
      ),
      ColumnEntity(
        id: 'col-5',
        title: 'Completado',
        order: 4,
        status: TaskStatus.completed,
        tasks: _mockTasks.where((t) => t.status == TaskStatus.completed).toList(),
      ),
    ];
  }
  
  // Método para agregar nueva tarea
  static void addTask(TaskEntity task) {
    _mockTasks.add(task);
  }
  
  // Método para mover tarea entre columnas
  static void moveTask(String taskId, TaskStatus newStatus) {
    final taskIndex = _mockTasks.indexWhere((t) => t.id == taskId);
    if (taskIndex != -1) {
      _mockTasks[taskIndex] = _mockTasks[taskIndex].copyWith(status: newStatus);
    }
  }

  static void deleteTask(String taskId) {
    _mockTasks.removeWhere((t) => t.id == taskId);
  }

  static void updateTask(TaskEntity task) {
    final index = _mockTasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _mockTasks[index] = task;
    }
  }
}
