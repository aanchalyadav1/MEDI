import 'package:flutter/material.dart';
import 'package:medipulse_ai/core/design_system/theme/app_colors.dart';
import 'package:medipulse_ai/core/design_system/theme/app_spacing.dart';
import 'package:medipulse_ai/core/design_system/theme/app_text_styles.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_button.dart';
import 'package:medipulse_ai/core/design_system/widgets/app_card.dart';
import 'package:medipulse_ai/core/navigation/app_router.dart';
import 'package:go_router/go_router.dart';

class MedicineListPage extends StatefulWidget {
  const MedicineListPage({super.key});

  @override
  State<MedicineListPage> createState() => _MedicineListPageState();
}

class _MedicineListPageState extends State<MedicineListPage> {
  final List<MedicineCardData> _medicines = [
    MedicineCardData(
      id: '1',
      name: 'Amoxicillin',
      dosage: '500mg',
      frequency: '3 times daily',
      nextDose: '2:00 PM',
      stock: 15,
      color: AppColors.primary,
    ),
    MedicineCardData(
      id: '2',
      name: 'Ibuprofen',
      dosage: '400mg',
      frequency: 'As needed',
      nextDose: 'Not scheduled',
      stock: 8,
      color: AppColors.secondary,
    ),
    MedicineCardData(
      id: '3',
      name: 'Vitamin D3',
      dosage: '1000IU',
      frequency: 'Once daily',
      nextDose: '8:00 PM',
      stock: 25,
      color: AppColors.success,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Medicines'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Navigate to add medicine
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Today's summary
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPaddingLG),
              child: AppCard(
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gapMD),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Today\'s Progress',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gapXS),
                          Text(
                            '2 of 3 doses taken',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gapSM),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Medicine list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPaddingLG,
                ),
                itemCount: _medicines.length,
                itemBuilder: (context, index) {
                  final medicine = _medicines[index];
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppSpacing.marginMD,
                    ),
                    child: AppCard(
                      onTap: () {
                        context.go('${AppRouter.medicines}/${medicine.id}');
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: medicine.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusMD,
                              ),
                            ),
                            child: Icon(
                              Icons.medication,
                              color: medicine.color,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gapMD),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  medicine.name,
                                  style: AppTextStyles.titleMedium.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.gapXS),
                                Text(
                                  '${medicine.dosage} • ${medicine.frequency}',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.gapXS),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time,
                                      size: 14,
                                      color: AppColors.textTertiary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      medicine.nextDose,
                                      style: AppTextStyles.bodySmall.copyWith(
                                        color: AppColors.textTertiary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gapSM),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.paddingSM,
                              vertical: AppSpacing.paddingXS,
                            ),
                            decoration: BoxDecoration(
                              color: medicine.stock <= 5
                                  ? AppColors.error.withOpacity(0.1)
                                  : AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSM,
                              ),
                            ),
                            child: Text(
                              '${medicine.stock} left',
                              style: AppTextStyles.labelSmall.copyWith(
                                color: medicine.stock <= 5
                                    ? AppColors.error
                                    : AppColors.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navigate to add medicine
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add),
        label: const Text('Add Medicine'),
      ),
    );
  }
}

class MedicineCardData {

  MedicineCardData({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.nextDose,
    required this.stock,
    required this.color,
  });
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String nextDose;
  final int stock;
  final Color color;
}
