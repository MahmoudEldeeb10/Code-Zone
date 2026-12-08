import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/network/app_exception.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../auth/presentation/cubit/submit_status.dart';
import '../../data/repositories/profile_repository.dart';
import '../cubit/change_password_cubit.dart';
import '../cubit/change_password_state.dart';

/// Gives the screen its own ChangePasswordCubit.
class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return ChangePasswordCubit(context.read<ProfileRepository>());
      },
      child: const _ChangePasswordView(),
    );
  }
}

class _ChangePasswordView extends StatefulWidget {
  const _ChangePasswordView();

  @override
  State<_ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<_ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    final ChangePasswordCubit cubit = context.read<ChangePasswordCubit>();

    if (cubit.state.status == SubmitStatus.loading) return;
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    cubit.changePassword(
      currentPassword: _currentController.text,
      newPassword: _newController.text,
    );
  }

  void _onStateChanged(BuildContext context, ChangePasswordState state) {
    final l10n = context.l10n;

    if (state.status == SubmitStatus.success) {
      showAppSnackBar(context, l10n.passwordChanged);
      context.pop();
    } else if (state.status == SubmitStatus.failure) {
      final AppException error = state.error!;

      // "Unauthorized" here means the current password is wrong.
      final String message = error.type == ExceptionType.unauthorized
          ? l10n.errorWrongCurrentPassword
          : error.localized(l10n);
      showAppSnackBar(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        final bool isLoading = state.status == SubmitStatus.loading;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.changePassword)),
          body: SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.changePasswordSubtitle,
                          style: context.bodySecondary,
                        ),
                        const SizedBox(height: AppSpacing.xxl),

                        AppTextField(
                          label: l10n.fieldCurrentPassword,
                          hint: l10n.hintPassword,
                          controller: _currentController,
                          isPassword: true,
                          textInputAction: TextInputAction.next,
                          enabled: !isLoading,
                          validator: (value) =>
                              Validators.required(value, l10n),
                        ),
                        const SizedBox(height: AppSpacing.lg),

                        AppTextField(
                          label: l10n.fieldNewPassword,
                          hint: l10n.hintNewPassword,
                          controller: _newController,
                          isPassword: true,
                          textInputAction: TextInputAction.next,
                          enabled: !isLoading,
                          validator: (value) =>
                              Validators.newPassword(value, l10n),
                        ),
                        const SizedBox(height: AppSpacing.lg),

                        AppTextField(
                          label: l10n.fieldConfirmPassword,
                          hint: l10n.hintNewPassword,
                          controller: _confirmController,
                          isPassword: true,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _submit(),
                          enabled: !isLoading,
                          validator: (value) => Validators.confirmPassword(
                            value,
                            _newController.text,
                            l10n,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxl),

                        AppButton(
                          label: l10n.changePassword,
                          isLoading: isLoading,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
