import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/constants/app_storage_keys.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/auth/data/models/user_profile_model.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>(
  (ref) => AuthLocalDataSource(ref.watch(keyValueStoreProvider)),
);

class AuthLocalDataSource {
  const AuthLocalDataSource(this._store);

  final KeyValueStore _store;

  Future<UserProfileModel?> getCurrentUser() async {
    final userId = _store.getString(AppStorageKeys.authSessionUserId);
    if (userId == null) {
      return null;
    }

    final users = await getUsers();
    return users.where((user) => user.id == userId).firstOrNull;
  }

  Future<List<UserProfileModel>> getUsers() async {
    final rawUsers = _store.getString(AppStorageKeys.authUsers);
    if (rawUsers == null) {
      final seededUsers = [_demoUser];
      await saveUsers(seededUsers);
      return seededUsers;
    }

    final decoded = jsonDecode(rawUsers) as List<dynamic>;
    return decoded
        .map((item) => UserProfileModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveSession(String userId) async {
    await _store.setString(AppStorageKeys.authSessionUserId, userId);
  }

  Future<void> clearSession() async {
    await _store.remove(AppStorageKeys.authSessionUserId);
  }

  Future<void> saveUsers(List<UserProfileModel> users) async {
    final payload = jsonEncode(users.map((user) => user.toJson()).toList());
    await _store.setString(AppStorageKeys.authUsers, payload);
  }

  Future<void> upsertUser(UserProfileModel user) async {
    final users = await getUsers();
    final index = users.indexWhere((item) => item.id == user.id);

    if (index == -1) {
      users.add(user);
    } else {
      users[index] = user;
    }

    await saveUsers(users);
  }

  static const _demoUser = UserProfileModel(
    id: 'user-demo',
    firstName: 'Lucas',
    lastName: 'Rocha',
    email: 'demo@gymapp.com',
    password: '123456',
    sex: BiologicalSex.male,
    heightCm: 178,
    currentWeightKg: 82.4,
    experienceLevel: ExperienceLevel.intermediate,
    primaryGoal: FitnessGoal.hypertrophy,
    secondaryGoals: [FitnessGoal.strength],
    workoutDaysPerWeek: 5,
    workoutDurationMinutes: 70,
    workoutLocation: WorkoutLocation.gym,
    availableEquipment: [
      EquipmentType.bodyweight,
      EquipmentType.barbell,
      EquipmentType.dumbbells,
      EquipmentType.machines,
      EquipmentType.cable,
    ],
    trainingPreferences: ['Treinos curtos', 'Carga progressiva'],
    physicalRestrictions: ['Sensibilidade no ombro direito'],
    interestedInNutrition: true,
    interestedInProgress: true,
    notificationsEnabled: true,
    onboardingCompleted: true,
  );
}
