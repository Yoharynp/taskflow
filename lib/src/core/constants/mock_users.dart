import 'package:taskflow/src/shared/models/user_model.dart';
import 'package:taskflow/src/core/constants/app_colors.dart';

class MockUsers {
  static const UserEntity currentUser = UserEntity(
    id: 'u1',
    name: 'Yohan R',
    email: 'yohan@example.com',
    color: AppColors.primaryPurple,
  );

  static const List<UserEntity> all = [
    currentUser,
    UserEntity(
      id: 'u2',
      name: 'Alice Dev',
      email: 'alice@example.com',
      color: AppColors.tagFrontend,
    ),
    UserEntity(
      id: 'u3',
      name: 'Bob Ops',
      email: 'bob@example.com',
      color: AppColors.tagDevOps,
    ),
    UserEntity(
      id: 'u4',
      name: 'Charlie Test',
      email: 'charlie@example.com',
      color: AppColors.tagTesting,
    ),
  ];
}

