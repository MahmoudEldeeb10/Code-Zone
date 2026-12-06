import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/network/app_exception.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/repositories/auth_repository.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import '../cubit/submit_status.dart';
import '../widgets/auth_brand.dart';
import '../widgets/auth_switch_prompt.dart';

/// Gives the screen its own LoginCubit.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(context.read<AuthRepository>()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final LoginCubit cubit = context.read<LoginCubit>();

    // Ignore the keyboard "done" button while a request is running.
    if (cubit.state.status == SubmitStatus.loading) return;
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    cubit.login(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  /// Reacts to success and failure (one-time events, not rebuilding the UI).
  void _onStateChanged(BuildContext context, LoginState state) {
    if (state.status == SubmitStatus.success) {
      // The router sees the new auth state and moves us to the courses tab.
      context.read<AuthCubit>().onAuthenticated(state.user!);
    } else if (state.status == SubmitStatus.failure) {
      final AppException error = state.error!;
      final l10n = context.l10n;
      final String message = error.type == ExceptionType.unauthorized
          ? l10n.errorInvalidCredentials
          : error.localized(l10n);

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bool isWide = Responsive.of(context) != ScreenSize.mobile;

    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        final bool isLoading = state.status == SubmitStatus.loading;

        final Widget registerPrompt = AuthSwitchPrompt(
          message: l10n.loginNewHere,
          actionLabel: l10n.goToRegister,
          onPressed: () => context.push(AppRoutes.register),
        );

        return Scaffold(
          body: SafeArea(
            child: Align(
              // Phone: content starts at the top. Big screen: centered card.
              alignment: isWide ? Alignment.center : Alignment.topCenter,
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  isWide ? AppSpacing.screenPadding : AppSpacing.xxxl * 1.5,
                  AppSpacing.screenPadding,
                  AppSpacing.screenPadding,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: isWide
                      ? Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.xxxl),
                            child: Column(
                              children: [
                                _buildForm(context, isLoading),
                                const SizedBox(height: AppSpacing.xl),
                                registerPrompt,
                              ],
                            ),
                          ),
                        )
                      : _buildForm(context, isLoading),
                ),
              ),
            ),
          ),
          // On phones the "create account" link stays at the bottom,
          // and the keyboard covers it while typing.
          bottomNavigationBar: isWide
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: registerPrompt,
                  ),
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
          const AuthBrand(),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.loginTagline, style: context.bodySecondary),
          const SizedBox(height: AppSpacing.xl),

          // Short green line under the tagline.
          Container(
            width: 56,
            height: 4,
            decoration: BoxDecoration(
              color: context.colors.primary,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          Text(l10n.loginWelcome, style: context.text.headlineLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.loginSubtitle, style: context.bodySecondary),
          const SizedBox(height: AppSpacing.xxxl),

          AppTextField(
            label: l10n.fieldEmail,
            hint: l10n.hintEmail,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            enabled: !isLoading,
            validator: (value) => Validators.email(value, l10n),
          ),
          const SizedBox(height: AppSpacing.xl),

          AppTextField(
            label: l10n.fieldPassword,
            hint: l10n.hintPassword,
            controller: _passwordController,
            isPassword: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            enabled: !isLoading,
            validator: (value) => Validators.required(value, l10n),
          ),
          const SizedBox(height: AppSpacing.sm),

          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () => context.push(AppRoutes.forgotPassword),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(l10n.forgotPasswordLink),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          AppButton(
            label: l10n.loginButton,
            isLoading: isLoading,
            onPressed: _submit,
          ),
          const SizedBox(height: AppSpacing.xxxl),

          Center(
            child: Text(
              l10n.loginFooterNote,
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
