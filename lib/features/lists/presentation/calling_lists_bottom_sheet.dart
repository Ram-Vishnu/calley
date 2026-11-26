import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/shimmer_box.dart';
import 'lists_provider.dart';

class CallingListsBottomSheet extends ConsumerStatefulWidget {
  const CallingListsBottomSheet({super.key});

  @override
  ConsumerState<CallingListsBottomSheet> createState() => _CallingListsBottomSheetState();
}

class _CallingListsBottomSheetState extends ConsumerState<CallingListsBottomSheet> with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  void _onRefresh() {
    _rotationController.repeat();
    ref.invalidate(callingListsProvider);
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _rotationController.stop();
        _rotationController.reset();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final listsAsync = ref.watch(callingListsProvider);
    final selectedList = ref.watch(selectedListProvider);

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Strip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: colors.navy,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select Calling List',
                  style: AppTextStyles.titleMedium(Colors.white),
                ),
                OutlinedButton.icon(
                  onPressed: _onRefresh,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white54),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  icon: RotationTransition(
                    turns: _rotationController,
                    child: const Icon(Icons.refresh, size: 16),
                  ),
                  label: const Text('Refresh', style: TextStyle(fontSize: 12, color: Colors.white)),
                ),
              ],
            ),
          ),

          // Lists Content
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 320),
            child: listsAsync.when(
              data: (lists) {
                if (lists.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'No calling lists found. Please upload a list on app.getcalley.com',
                      style: AppTextStyles.bodyMedium(colors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: lists.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: colors.outline.withOpacity(0.5),
                  ),
                  itemBuilder: (context, index) {
                    final item = lists[index];
                    final isSelected = selectedList?.id == item.id;

                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      title: Text(
                        item.name,
                        style: AppTextStyles.titleMedium(colors.textPrimary).copyWith(
                          color: isSelected ? colors.primary : colors.textPrimary,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: isSelected ? colors.primary : colors.textSecondary,
                      ),
                      onTap: () {
                        ref.read(selectedListProvider.notifier).selectList(item);
                        Navigator.pop(context);
                      },
                    );
                  },
                );
              },
              loading: () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 3,
                itemBuilder: (context, index) => const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: ShimmerBox(width: double.infinity, height: 48),
                ),
              ),
              error: (err, stack) => ErrorState(
                message: err.toString(),
                onRetry: _onRefresh,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
