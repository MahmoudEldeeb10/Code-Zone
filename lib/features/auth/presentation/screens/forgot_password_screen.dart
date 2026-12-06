import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/repositories/auth_repository.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';
import '../cubit/submit_status.dart';
import '../widgets/auth_scaffold.dart';

/// Gives the screen its own ForgotPasswordCubit.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgotPasswordCubit(context.read<AuthRepository>()),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    final ForgotPasswordCubit cubit = context.read<ForgotPasswordCubit>();

    if (cubit.state.status == SubmitStatus.loading) return;
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    cubit.sendResetLink(_emailController.text);
  }

  void _onStateChanged(BuildContext context, ForgotPasswordState state) {
    if (state.status == SubmitStatus.failure) {
      final String message = state.error!.localized(context.l10n);

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        final bool isLoading = state.status == SubmitStatus.loading;
        final bool isSent = state.status == SubmitStatus.success;

        return AuthScaffold(
          // An empty app bar gives us the back arrow.
          appBar: AppBar(),
          // Smooth fade between the form and the "link sent" message.
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: isSent
                ? const _ResetSentView(key: ValueKey('sent'))
                : _buildForm(context, isLoading),
          ),
        );
      },
    );
  }

  Widget _buildForm(BuildContext context, bool isLoading) {
    final l10n = context.l10n;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: context.colors.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: Icon(
              Icons.lock_reset_rounded,
              color: context.colors.primary,
              size: 30,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(l10n.forgotPasswordLink, style: context.text.headlineLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.forgotSubtitle, style: context.bodySecondary),
          const SizedBox(height: AppSpacing.xxxl),

          AppTextField(
            label: l10n.fieldEmail,
            hint: l10n.hintEmail,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            enabled: !isLoading,
            validator: (value) => Validators.email(value, l10n),
          ),
          const SizedBox(height: AppSpacing.xl),

          AppButton(
            label: l10n.sendResetLink,
            isLoading: isLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

/// The confirmation shown after the link is sent.
class _ResetSentView extends StatelessWidget {
  const _ResetSentView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        const SizedBox(height: AppSpacing.xl),
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: context.colors.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.mark_email_read_outlined,
            color: context.colors.primary,
            size: 36,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          l10n.resetSentTitle,
          textAlign: TextAlign.center,
          style: context.text.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.resetSentMessage,
          textAlign: TextAlign.center,
          style: context.bodySecondary,
        ),
        const SizedBox(height: AppSpacing.xxxl),
        AppButton(
          label: l10n.backToLogin,
          onPressed: () => context.go(AppRoutes.login),
        ),
      ],
    );
  }
}
