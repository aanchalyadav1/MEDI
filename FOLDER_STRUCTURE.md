# MediPulse AI - Folder Structure

```
medipulse_ai/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_constants.dart
│   │   │   ├── asset_constants.dart
│   │   │   ├── string_constants.dart
│   │   │   └── api_constants.dart
│   │   │
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   ├── app_colors.dart
│   │   │   ├── app_text_styles.dart
│   │   │   └── app_decorations.dart
│   │   │
│   │   ├── utils/
│   │   │   ├── validators.dart
│   │   │   ├── formatters.dart
│   │   │   ├── date_utils.dart
│   │   │   └── extensions.dart
│   │   │
│   │   ├── services/
│   │   │   ├── navigation_service.dart
│   │   │   ├── notification_service.dart
│   │   │   ├── voice_service.dart
│   │   │   ├── ocr_service.dart
│   │   │   ├── sync_service.dart
│   │   │   └── analytics_service.dart
│   │   │
│   │   ├── network/
│   │   │   ├── api_client.dart
│   │   │   ├── api_exception.dart
│   │   │   └── network_info.dart
│   │   │
│   │   └── widgets/
│   │       ├── common/
│   │       │   ├── app_button.dart
│   │       │   ├── app_text_field.dart
│   │       │   ├── app_card.dart
│   │       │   ├── app_loading.dart
│   │       │   └── app_error.dart
│   │       │
│   │       └── animated/
│   │           ├── fade_in.dart
│   │           ├── slide_in.dart
│   │           └── scale_in.dart
│   │
│   ├── features/
│   │   ├── auth/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── user.dart
│   │   │   │   │   └── user_role.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── login_usecase.dart
│   │   │   │   │   ├── register_usecase.dart
│   │   │   │   │   ├── logout_usecase.dart
│   │   │   │   │   ├── verify_otp_usecase.dart
│   │   │   │   │   └── get_current_user_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── auth_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── auth_remote_datasource.dart
│   │   │   │   │   └── auth_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── user_model.dart
│   │   │   │       └── user_role_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── auth_provider.dart
│   │   │       │   └── auth_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── login_screen.dart
│   │   │       │   ├── register_screen.dart
│   │   │       │   ├── otp_verification_screen.dart
│   │   │       │   └── role_selection_screen.dart
│   │   │       └── widgets/
│   │   │           ├── auth_form.dart
│   │   │           └── role_card.dart
│   │   │
│   │   ├── profile/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── patient_profile.dart
│   │   │   │   │   ├── caregiver_profile.dart
│   │   │   │   │   ├── medical_history.dart
│   │   │   │   │   └── emergency_contact.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── create_profile_usecase.dart
│   │   │   │   │   ├── update_profile_usecase.dart
│   │   │   │   │   ├── get_profile_usecase.dart
│   │   │   │   │   └── delete_profile_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── profile_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── profile_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── profile_remote_datasource.dart
│   │   │   │   │   └── profile_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── patient_profile_model.dart
│   │   │   │       └── medical_history_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── profile_provider.dart
│   │   │       │   └── profile_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── profile_list_screen.dart
│   │   │       │   ├── create_profile_screen.dart
│   │   │       │   ├── edit_profile_screen.dart
│   │   │       │   └── medical_history_screen.dart
│   │   │       └── widgets/
│   │   │           ├── profile_card.dart
│   │   │           └── medical_history_form.dart
│   │   │
│   │   ├── medicine/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── medicine.dart
│   │   │   │   │   ├── dosage.dart
│   │   │   │   │   ├── medicine_timing.dart
│   │   │   │   │   └── medicine_intake.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── add_medicine_usecase.dart
│   │   │   │   │   ├── update_medicine_usecase.dart
│   │   │   │   │   ├── delete_medicine_usecase.dart
│   │   │   │   │   ├── get_medicines_usecase.dart
│   │   │   │   │   ├── record_intake_usecase.dart
│   │   │   │   │   └── check_refill_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── medicine_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── medicine_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── medicine_remote_datasource.dart
│   │   │   │   │   └── medicine_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── medicine_model.dart
│   │   │   │       └── dosage_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── medicine_provider.dart
│   │   │       │   └── medicine_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── medicine_list_screen.dart
│   │   │       │   ├── add_medicine_screen.dart
│   │   │       │   ├── edit_medicine_screen.dart
│   │   │       │   └── medicine_detail_screen.dart
│   │   │       └── widgets/
│   │   │           ├── medicine_card.dart
│   │   │           ├── dosage_form.dart
│   │   │           └── timing_selector.dart
│   │   │
│   │   ├── reminder/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── reminder.dart
│   │   │   │   │   ├── reminder_schedule.dart
│   │   │   │   │   └── reminder_escalation.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── schedule_reminder_usecase.dart
│   │   │   │   │   ├── cancel_reminder_usecase.dart
│   │   │   │   │   ├── snooze_reminder_usecase.dart
│   │   │   │   │   └── escalate_reminder_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── reminder_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── reminder_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── reminder_remote_datasource.dart
│   │   │   │   │   └── reminder_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── reminder_model.dart
│   │   │   │       └── reminder_schedule_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── reminder_provider.dart
│   │   │       │   └── reminder_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── reminder_list_screen.dart
│   │   │       │   ├── reminder_settings_screen.dart
│   │   │       │   └── reminder_alert_screen.dart
│   │   │       └── widgets/
│   │   │           ├── reminder_card.dart
│   │   │           └── escalation_timeline.dart
│   │   │
│   │   ├── adherence/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── adherence_record.dart
│   │   │   │   │   ├── adherence_stats.dart
│   │   │   │   │   └── streak.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── record_adherence_usecase.dart
│   │   │   │   │   ├── get_adherence_stats_usecase.dart
│   │   │   │   │   ├── calculate_streak_usecase.dart
│   │   │   │   │   └── detect_missed_dose_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── adherence_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── adherence_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── adherence_remote_datasource.dart
│   │   │   │   │   └── adherence_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── adherence_record_model.dart
│   │   │   │       └── streak_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── adherence_provider.dart
│   │   │       │   └── adherence_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── adherence_dashboard_screen.dart
│   │   │       │   ├── adherence_history_screen.dart
│   │   │       │   └── streak_screen.dart
│   │   │       └── widgets/
│   │   │           ├── adherence_chart.dart
│   │   │           └── streak_badge.dart
│   │   │
│   │   ├── caregiver/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── caregiver_link.dart
│   │   │   │   │   ├── permission.dart
│   │   │   │   │   └── caregiver_request.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── send_caregiver_request_usecase.dart
│   │   │   │   │   ├── accept_caregiver_request_usecase.dart
│   │   │   │   │   ├── revoke_permission_usecase.dart
│   │   │   │   │   └── get_linked_patients_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── caregiver_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── caregiver_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── caregiver_remote_datasource.dart
│   │   │   │   │   └── caregiver_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── caregiver_link_model.dart
│   │   │   │       └── permission_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── caregiver_provider.dart
│   │   │       │   └── caregiver_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── caregiver_dashboard_screen.dart
│   │   │       │   ├── link_patient_screen.dart
│   │   │       │   ├── permission_settings_screen.dart
│   │   │       │   └── caregiver_requests_screen.dart
│   │   │       └── widgets/
│   │   │           ├── patient_card.dart
│   │   │           └── permission_selector.dart
│   │   │
│   │   ├── organization/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── organization.dart
│   │   │   │   │   ├── organization_member.dart
│   │   │   │   │   └── organization_stats.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── create_organization_usecase.dart
│   │   │   │   │   ├── assign_patient_usecase.dart
│   │   │   │   │   ├── get_org_stats_usecase.dart
│   │   │   │   │   └── manage_staff_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── organization_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── organization_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── organization_remote_datasource.dart
│   │   │   │   │   └── organization_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── organization_model.dart
│   │   │   │       └── organization_member_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── organization_provider.dart
│   │   │       │   └── organization_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── organization_dashboard_screen.dart
│   │   │       │   ├── patient_assignment_screen.dart
│   │   │       │   ├── staff_management_screen.dart
│   │   │       │   └── org_analytics_screen.dart
│   │   │       └── widgets/
│   │   │           ├── patient_grid.dart
│   │   │           └── stats_card.dart
│   │   │
│   │   ├── chatbot/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── chat_message.dart
│   │   │   │   │   ├── chat_session.dart
│   │   │   │   │   └── health_response.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── send_message_usecase.dart
│   │   │   │   │   ├── get_health_advice_usecase.dart
│   │   │   │   │   └── explain_medicine_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── chatbot_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── chatbot_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── chatbot_remote_datasource.dart
│   │   │   │   │   └── chatbot_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── chat_message_model.dart
│   │   │   │       └── health_response_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── chatbot_provider.dart
│   │   │       │   └── chatbot_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── chatbot_screen.dart
│   │   │       │   └── chat_history_screen.dart
│   │   │       └── widgets/
│   │   │           ├── chat_bubble.dart
│   │   │           └── quick_actions.dart
│   │   │
│   │   ├── exercise/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── exercise.dart
│   │   │   │   │   ├── exercise_recommendation.dart
│   │   │   │   │   └── exercise_plan.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── get_recommendations_usecase.dart
│   │   │   │   │   ├── create_exercise_plan_usecase.dart
│   │   │   │   │   └── log_exercise_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── exercise_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── exercise_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── exercise_remote_datasource.dart
│   │   │   │   │   └── exercise_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── exercise_model.dart
│   │   │   │       └── exercise_recommendation_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── exercise_provider.dart
│   │   │       │   └── exercise_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── exercise_recommendation_screen.dart
│   │   │       │   ├── exercise_plan_screen.dart
│   │   │       │   └── exercise_library_screen.dart
│   │   │       └── widgets/
│   │   │           ├── exercise_card.dart
│   │   │           └── exercise_player.dart
│   │   │
│   │   ├── diet/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── diet_recommendation.dart
│   │   │   │   │   ├── meal_plan.dart
│   │   │   │   │   └── food_restriction.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── get_diet_recommendations_usecase.dart
│   │   │   │   │   ├── create_meal_plan_usecase.dart
│   │   │   │   │   └── check_food_interaction_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── diet_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── diet_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── diet_remote_datasource.dart
│   │   │   │   │   └── diet_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── diet_recommendation_model.dart
│   │   │   │       └── meal_plan_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── diet_provider.dart
│   │   │       │   └── diet_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── diet_recommendation_screen.dart
│   │   │       │   ├── meal_plan_screen.dart
│   │   │       │   └── food_restrictions_screen.dart
│   │   │       └── widgets/
│   │   │           ├── meal_card.dart
│   │   │           └── restriction_badge.dart
│   │   │
│   │   ├── gamification/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── badge.dart
│   │   │   │   │   ├── reward.dart
│   │   │   │   │   ├── xp_points.dart
│   │   │   │   │   └── behavioral_persona.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── award_badge_usecase.dart
│   │   │   │   │   ├── calculate_xp_usecase.dart
│   │   │   │   │   ├── detect_persona_usecase.dart
│   │   │   │   │   └── get_rewards_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── gamification_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── gamification_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── gamification_remote_datasource.dart
│   │   │   │   │   └── gamification_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── badge_model.dart
│   │   │   │       └── reward_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── gamification_provider.dart
│   │   │       │   └── gamification_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── badges_screen.dart
│   │   │       │   ├── rewards_screen.dart
│   │   │       │   └── leaderboard_screen.dart
│   │   │       └── widgets/
│   │   │           ├── badge_display.dart
│   │   │           └── xp_progress.dart
│   │   │
│   │   ├── analytics/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── adherence_chart.dart
│   │   │   │   │   ├── medication_analytics.dart
│   │   │   │   │   ├── risk_indicator.dart
│   │   │   │   │   └── patient_insight.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── generate_adherence_chart_usecase.dart
│   │   │   │   │   ├── calculate_risk_score_usecase.dart
│   │   │   │   │   └── get_patient_insights_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── analytics_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── analytics_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── analytics_remote_datasource.dart
│   │   │   │   │   └── analytics_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── adherence_chart_model.dart
│   │   │   │       └── risk_indicator_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── analytics_provider.dart
│   │   │       │   └── analytics_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── analytics_dashboard_screen.dart
│   │   │       │   ├── adherence_report_screen.dart
│   │   │       │   └── risk_analysis_screen.dart
│   │   │       └── widgets/
│   │   │           ├── adherence_chart_widget.dart
│   │   │           └── risk_indicator_card.dart
│   │   │
│   │   ├── emergency/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── emergency_alert.dart
│   │   │   │   │   ├── emergency_contact.dart
│   │   │   │   │   └── sos_request.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── trigger_sos_usecase.dart
│   │   │   │   │   ├── send_emergency_alert_usecase.dart
│   │   │   │   │   └── share_location_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── emergency_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── emergency_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── emergency_remote_datasource.dart
│   │   │   │   │   └── emergency_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── emergency_alert_model.dart
│   │   │   │       └── sos_request_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── emergency_provider.dart
│   │   │       │   └── emergency_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── sos_screen.dart
│   │   │       │   ├── emergency_contacts_screen.dart
│   │   │       │   └── emergency_history_screen.dart
│   │   │       └── widgets/
│   │   │           ├── sos_button.dart
│   │   │           └── emergency_contact_card.dart
│   │   │
│   │   ├── voice/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── voice_command.dart
│   │   │   │   │   └── voice_log.dart
│   │   │   │   ├── usecases/
│   │   │   │   │   ├── process_voice_command_usecase.dart
│   │   │   │   │   ├── log_medicine_intake_usecase.dart
│   │   │   │   │   └── get_voice_history_usecase.dart
│   │   │   │   └── repositories/
│   │   │   │       └── voice_repository.dart
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   │   └── voice_repository_impl.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── voice_remote_datasource.dart
│   │   │   │   │   └── voice_local_datasource.dart
│   │   │   │   └── models/
│   │   │   │       ├── voice_command_model.dart
│   │   │   │       └── voice_log_model.dart
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── voice_provider.dart
│   │   │       │   └── voice_state.dart
│   │   │       ├── screens/
│   │   │       │   ├── voice_command_screen.dart
│   │   │       │   └── voice_history_screen.dart
│   │   │       └── widgets/
│   │   │           ├── voice_recorder.dart
│   │   │           └── voice_feedback.dart
│   │   │
│   │   └── ocr/
│   │       ├── domain/
│   │       │   ├── entities/
│   │       │   │   ├── prescription_scan.dart
│   │       │   │   ├── extracted_medicine.dart
│   │       │   │   └── ocr_result.dart
│   │       │   ├── usecases/
│   │       │   │   ├── scan_prescription_usecase.dart
│   │       │   │   ├── extract_medicine_info_usecase.dart
│   │       │   │   └── confirm_extraction_usecase.dart
│   │       │   └── repositories/
│   │       │       └── ocr_repository.dart
│   │       │
│   │       ├── data/
│   │       │   ├── repositories/
│   │       │   │   └── ocr_repository_impl.dart
│   │       │   ├── datasources/
│   │       │   │   ├── ocr_remote_datasource.dart
│   │       │   │   └── ocr_local_datasource.dart
│   │       │   └── models/
│   │       │       ├── prescription_scan_model.dart
│   │       │       └── extracted_medicine_model.dart
│   │       │
│   │       └── presentation/
│   │           ├── providers/
│   │           │   ├── ocr_provider.dart
│   │           │   └── ocr_state.dart
│   │           ├── screens/
│   │           │   ├── scan_prescription_screen.dart
│   │           │   ├── extraction_confirmation_screen.dart
│   │           │   └── scan_history_screen.dart
│   │           └── widgets/
│   │               ├── camera_scanner.dart
│   │               └── extraction_result.dart
│   │
│   └── shared/
│       ├── routes/
│       │   ├── app_router.dart
│       │   └── route_constants.dart
│       │
│       └── providers/
│           ├── app_provider.dart
│           └── connectivity_provider.dart
│── test/
│   ├── unit/
│   │   ├── auth/
│   │   ├── profile/
│   │   └── medicine/
│   ├── widget/
│   └── integration/
├── pubspec.yaml
├── analysis_options.yaml
├── README.md
└── docs/
    ├── database_schema.md
    ├── supabase_setup.md
    └── api_documentation.md
