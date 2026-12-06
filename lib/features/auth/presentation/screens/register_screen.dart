import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/governorates.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dropdown_field.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/repositories/auth_repository.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';
import '../cubit/submit_status.dart';
import '../widgets/auth_brand.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_switch_prompt.dart';

/// Gives the screen its own RegisterCubit.
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(context.read<AuthRepository>()),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  /// The chosen governorate key (for example 'cairo').
  String? _governorate;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final RegisterCubit cubit = context.read<RegisterCubit>();

    if (cubit.state.status == SubmitStatus.loading) return;
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    cubit.register(
      fullName: _nameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      governorate: _governorate!, // The validator guarantees it is not null.
      password: _passwordController.text,
    );
  }

  void _onStateChanged(BuildContext context, RegisterState state) {
    if (state.status == SubmitStatus.success) {
      // The router sees the new auth state and moves us to the courses tab.
      context.read<AuthCubit>().onAuthenticated(state.user!);
    } else if (state.status == SubmitStatus.failure) {
      final String message = state.error!.localized(context.l10n);

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<RegisterCubit, RegisterState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        final bool isLoading = state.status == SubmitStatus.loading;

        return AuthScaffold(
          footer: AuthSwitchPrompt(
            message: l10n.registerHaveAccount,
            actionLabel: l10n.goToLogin,
            onPressed: () => context.go(AppRoutes.login),
          ),
          child: _buildForm(context, isLoading),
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
          const AuthBrand(isLarge: false),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.registerTitle, style: context.text.headlineLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.registerSubtitle, style: context.bodySecondary),
          const SizedBox(height: AppSpacing.xxl),

          AppTextField(
            label: l10n.fieldFullName,
            hint: l10n.hintFullName,
            controller: _nameController,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
            validator: (value) => Validators.fullName(value, l10n),
          ),
          const SizedBox(height: AppSpacing.lg),

          AppTextField(
            label: l10n.fieldEmail,
            hint: l10n.hintEmail,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
            validator: (value) => Validators.email(value, l10n),
          ),
          const SizedBox(height: AppSpacing.lg),

          AppTextField(
            label: l10n.fieldPhone,
            hint: l10n.hintPhone,
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
            validator: (value) => Validators.phone(value, l10n),
          ),
          const SizedBox(height: AppSpacing.lg),

          AppDropdownField(
            label: l10n.fieldGovernorate,
            hint: l10n.hintGovernorate,
            enabled: !isLoading,
            items: [
              for (final String key in governorateKeys)
                DropdownMenuItem(
                  value: key,
                  child: Text(l10n.governorateName(key)),
                ),
            ],
            onChanged: (value) => _governorate = value,
            validator: (value) => Validators.required(value, l10n),
          ),
          const SizedBox(height: AppSpacing.lg),

          AppTextField(
            label: l10n.fieldPassword,
            hint: l10n.hintNewPassword,
            controller: _passwordController,
            isPassword: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            enabled: !isLoading,
            validator: (value) => Validators.newPassword(value, l10n),
          ),
          const SizedBox(height: AppSpacing.md),

          Text(l10n.registerTerms, style: context.text.bodySmall),
          const SizedBox(height: AppSpacing.xl),

          AppButton(
            label: l10n.registerButton,
            isLoading: isLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
