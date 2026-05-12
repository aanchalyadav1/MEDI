import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_model.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_plan_model.dart';
import 'package:medipulse_ai/features/exercise/data/models/exercise_session_model.dart';

abstract class ExerciseRemoteDataSource {
  Future<List<ExerciseModel>> getExercises({
    String? category,
    String? difficulty,
    String? muscleGroup,
  });
  Future<ExerciseModel> getExercise(String exerciseId);
  Future<List<ExerciseModel>> getRecommendedExercises(String profileId);
  Future<ExercisePlanModel> createPlan(ExercisePlanModel plan);
  Future<ExercisePlanModel> updatePlan(ExercisePlanModel plan);
  Future<ExercisePlanModel> getPlan(String planId);
  Future<List<ExercisePlanModel>> getPlans(String profileId);
  Future<void> deletePlan(String planId);
  Future<ExercisePlanModel> activatePlan(String planId);
  Future<ExercisePlanModel> deactivatePlan(String planId);
  Future<ExerciseSessionModel> scheduleSession(ExerciseSessionModel session);
  Future<ExerciseSessionModel> startSession(String sessionId);
  Future<ExerciseSessionModel> completeSession(
    String sessionId,
    int durationMinutes,
    int caloriesBurned,
    int? intensityRating,
    int? satisfactionRating,
    String? notes,
  );
  Future<ExerciseSessionModel> skipSession(String sessionId);
  Future<List<ExerciseSessionModel>> getSessions(String profileId,
      {DateTime? startDate, DateTime? endDate});
  Future<List<ExerciseSessionModel>> getUpcomingSessions(String profileId);
  Future<List<ExerciseSessionModel>> getSessionHistory(String profileId);
  Future<ExercisePlanModel> generatePersonalizedPlan(
    String profileId,
    String goal,
    String difficulty,
    int weeklyFrequency,
  );
  Future<List<ExerciseModel>> getExercisesByGoal(String goal, String difficulty);
  Future<Map<String, dynamic>> getExerciseStats(String profileId);
  Future<Map<String, dynamic>> getWeeklyProgress(String profileId);
}

class ExerciseRemoteDataSourceImpl implements ExerciseRemoteDataSource {

  ExerciseRemoteDataSourceImpl(this.supabaseClient);
  final SupabaseClient supabaseClient;

  @override
  Future<List<ExerciseModel>> getExercises({
    String? category,
    String? difficulty,
    String? muscleGroup,
  }) async {
    try {
      var query = supabaseClient.from('exercises').select();

      if (category != null) {
        query = query.eq('category', category);
      }
      if (difficulty != null) {
        query = query.eq('difficulty', difficulty);
      }
      if (muscleGroup != null) {
        query = query.contains('muscle_groups', muscleGroup);
      }

      final response = await query.order('name', ascending: true);

      return response
          .map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExerciseModel> getExercise(String exerciseId) async {
    try {
      final response = await supabaseClient
          .from('exercises')
          .select()
          .eq('id', exerciseId)
          .single();

      return ExerciseModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ExerciseModel>> getRecommendedExercises(String profileId) async {
    try {
      final response = await supabaseClient
          .from('exercises')
          .select()
          .eq('is_recommended', true)
          .order('name', ascending: true);

      return response
          .map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExercisePlanModel> createPlan(ExercisePlanModel plan) async {
    try {
      final response = await supabaseClient.from('exercise_plans').insert({
        'profile_id': plan.profileId,
        'name': plan.name,
        'description': plan.description,
        'goal': plan.goal,
        'duration_weeks': plan.durationWeeks,
        'weekly_frequency': plan.weeklyFrequency,
        'duration_per_session': plan.durationPerSession,
        'difficulty': plan.difficulty,
        'exercise_ids': plan.exerciseIds,
        'is_active': plan.isActive,
        'start_date': plan.startDate.toIso8601String(),
        'end_date': plan.endDate?.toIso8601String(),
      }).select().single();

      return ExercisePlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExercisePlanModel> updatePlan(ExercisePlanModel plan) async {
    try {
      final response = await supabaseClient
          .from('exercise_plans')
          .update({
            'name': plan.name,
            'description': plan.description,
            'goal': plan.goal,
            'duration_weeks': plan.durationWeeks,
            'weekly_frequency': plan.weeklyFrequency,
            'duration_per_session': plan.durationPerSession,
            'difficulty': plan.difficulty,
            'exercise_ids': plan.exerciseIds,
            'is_active': plan.isActive,
            'end_date': plan.endDate?.toIso8601String(),
          })
          .eq('id', plan.id)
          .select()
          .single();

      return ExercisePlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExercisePlanModel> getPlan(String planId) async {
    try {
      final response = await supabaseClient
          .from('exercise_plans')
          .select()
          .eq('id', planId)
          .single();

      return ExercisePlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ExercisePlanModel>> getPlans(String profileId) async {
    try {
      final response = await supabaseClient
          .from('exercise_plans')
          .select()
          .eq('profile_id', profileId)
          .order('created_at', ascending: false);

      return response
          .map((e) => ExercisePlanModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<void> deletePlan(String planId) async {
    try {
      await supabaseClient.from('exercise_plans').delete().eq('id', planId);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExercisePlanModel> activatePlan(String planId) async {
    try {
      final response = await supabaseClient
          .from('exercise_plans')
          .update({'is_active': true})
          .eq('id', planId)
          .select()
          .single();

      return ExercisePlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExercisePlanModel> deactivatePlan(String planId) async {
    try {
      final response = await supabaseClient
          .from('exercise_plans')
          .update({'is_active': false})
          .eq('id', planId)
          .select()
          .single();

      return ExercisePlanModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExerciseSessionModel> scheduleSession(ExerciseSessionModel session) async {
    try {
      final response = await supabaseClient.from('exercise_sessions').insert({
        'profile_id': session.profileId,
        'plan_id': session.planId,
        'exercise_id': session.exerciseId,
        'scheduled_date': session.scheduledDate.toIso8601String(),
        'duration_minutes': session.durationMinutes,
        'calories_burned': session.caloriesBurned,
        'status': session.status,
        'notes': session.notes,
      }).select().single();

      return ExerciseSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExerciseSessionModel> startSession(String sessionId) async {
    try {
      final response = await supabaseClient
          .from('exercise_sessions')
          .update({
            'status': 'in_progress',
            'started_at': DateTime.now().toIso8601String(),
          })
          .eq('id', sessionId)
          .select()
          .single();

      return ExerciseSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExerciseSessionModel> completeSession(
    String sessionId,
    int durationMinutes,
    int caloriesBurned,
    int? intensityRating,
    int? satisfactionRating,
    String? notes,
  ) async {
    try {
      final response = await supabaseClient
          .from('exercise_sessions')
          .update({
            'status': 'completed',
            'completed_at': DateTime.now().toIso8601String(),
            'duration_minutes': durationMinutes,
            'calories_burned': caloriesBurned,
            'intensity_rating': intensityRating,
            'satisfaction_rating': satisfactionRating,
            'notes': notes,
          })
          .eq('id', sessionId)
          .select()
          .single();

      return ExerciseSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExerciseSessionModel> skipSession(String sessionId) async {
    try {
      final response = await supabaseClient
          .from('exercise_sessions')
          .update({'status': 'skipped'})
          .eq('id', sessionId)
          .select()
          .single();

      return ExerciseSessionModel.fromJson(response);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ExerciseSessionModel>> getSessions(String profileId,
      {DateTime? startDate, DateTime? endDate}) async {
    try {
      var query = supabaseClient
          .from('exercise_sessions')
          .select()
          .eq('profile_id', profileId);

      if (startDate != null) {
        query = query.gte('scheduled_date', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('scheduled_date', endDate.toIso8601String());
      }

      final response = await query.order('scheduled_date', ascending: false);

      return response
          .map((e) => ExerciseSessionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ExerciseSessionModel>> getUpcomingSessions(String profileId) async {
    try {
      final now = DateTime.now();
      final response = await supabaseClient
          .from('exercise_sessions')
          .select()
          .eq('profile_id', profileId)
          .gte('scheduled_date', now.toIso8601String())
          .in_('status', ['scheduled', 'in_progress'])
          .order('scheduled_date', ascending: true);

      return response
          .map((e) => ExerciseSessionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ExerciseSessionModel>> getSessionHistory(String profileId) async {
    try {
      final response = await supabaseClient
          .from('exercise_sessions')
          .select()
          .eq('profile_id', profileId)
          .eq('status', 'completed')
          .order('completed_at', ascending: false);

      return response
          .map((e) => ExerciseSessionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<ExercisePlanModel> generatePersonalizedPlan(
    String profileId,
    String goal,
    String difficulty,
    int weeklyFrequency,
  ) async {
    try {
      final exercises = await getExercisesByGoal(goal, difficulty);
      final exerciseIds = exercises.map((e) => e.id).toList();

      final plan = ExercisePlanModel(
        id: '',
        profileId: profileId,
        name: 'Personalized $goal Plan',
        description: 'A personalized exercise plan for $goal',
        goal: goal,
        durationWeeks: 8,
        weeklyFrequency: weeklyFrequency,
        durationPerSession: 30,
        difficulty: difficulty,
        exerciseIds: exerciseIds,
        isActive: true,
        startDate: DateTime.now(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      return await createPlan(plan);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<List<ExerciseModel>> getExercisesByGoal(String goal, String difficulty) async {
    try {
      String category;
      switch (goal) {
        case 'weight_loss':
          category = 'cardio';
          break;
        case 'muscle_gain':
          category = 'strength';
          break;
        case 'flexibility':
          category = 'flexibility';
          break;
        default:
          category = 'cardio';
      }

      return await getExercises(category: category, difficulty: difficulty);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getExerciseStats(String profileId) async {
    try {
      final history = await getSessionHistory(profileId);
      final totalSessions = history.length;
      final totalCalories = history.fold<int>(0, (sum, s) => sum + s.caloriesBurned);
      final totalDuration = history.fold<int>(0, (sum, s) => sum + s.durationMinutes);

      return {
        'total_sessions': totalSessions,
        'total_calories_burned': totalCalories,
        'total_duration_minutes': totalDuration,
        'average_session_duration': totalSessions > 0 ? totalDuration / totalSessions : 0,
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> getWeeklyProgress(String profileId) async {
    try {
      final now = DateTime.now();
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));

      final sessions = await getSessions(profileId,
          startDate: startOfWeek, endDate: endOfWeek);

      final completedSessions = sessions.where((s) => s.isCompleted).length;
      final scheduledSessions = sessions.length;
      final completionRate = scheduledSessions > 0
          ? (completedSessions / scheduledSessions) * 100
          : 0.0;

      return {
        'scheduled_sessions': scheduledSessions,
        'completed_sessions': completedSessions,
        'completion_rate': completionRate,
        'week_start': startOfWeek.toIso8601String(),
        'week_end': endOfWeek.toIso8601String(),
      };
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
