import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:fitai/features/plan/presentation/providers/plan_provider.dart';
import 'package:fitai/features/plan/presentation/widgets/feedback_chip.dart';
import 'package:fitai/shared/widgets/adaptive_scroll_column.dart';
import 'package:fitai/shared/widgets/app_text_field.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

const _maxComment = 500;

class FeedbackScreen extends HookConsumerWidget {
  const FeedbackScreen({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = useState<Valoracion?>(null);
    final commentCtrl = useTextEditingController();
    final isSaving = useState(false);

    Future<void> onSubmit() async {
      final valoracion = selected.value;
      if (valoracion == null) return;

      isSaving.value = true;
      await ref.read(activePlanProvider.notifier).submitFeedback(
            SessionFeedback(
              sessionId: sessionId,
              valoracion: valoracion,
              comentario:
                  commentCtrl.text.isEmpty ? null : commentCtrl.text,
            ),
          );
      isSaving.value = false;

      if (context.mounted) const HomeRoute().go(context);
    }

    final colors = AppColors.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || !context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Termina la valoración para continuar.'),
          ),
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: AdaptiveScrollColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                const ExcludeSemantics(
                  child: Center(
                    child: Text('🎉', style: TextStyle(fontSize: 56)),
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  header: true,
                  child: Text(
                    '¡Sesión completada!',
                    style: AppTextStyles.displayLarge(colors),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '¿Cómo te ha ido?',
                  style: AppTextStyles.bodyLarge(colors)
                      .copyWith(color: colors.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                for (final v in Valoracion.values) ...[
                  FeedbackChip(
                    valoracion: v,
                    selected: selected.value == v,
                    onTap: () => selected.value = v,
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 12),
                AppTextField(
                  label: 'Comentario (opcional)',
                  hint: 'Cuéntanos cómo te ha ido',
                  controller: commentCtrl,
                  maxLength: _maxComment,
                  maxLines: 3,
                  minLines: 3,
                  textInputAction: TextInputAction.newline,
                ),
                const Spacer(),
                PrimaryButton(
                  label: 'Guardar',
                  isLoading: isSaving.value,
                  onPressed: selected.value == null ? null : onSubmit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
