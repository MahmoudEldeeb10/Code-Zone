import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/governorates.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dropdown_field.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/submit_status.dart';
import '../../data/repositories/profile_repository.dart';
import '../cubit/edit_profile_cubit.dart';
import '../cubit/edit_profile_state.dart';

/// Gives the screen its own EditProfileCubit.
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditProfileCubit(context.read<ProfileRepository>()),
      child: const _EditProfileView(),
    );
  }
}

class _EditProfileView extends StatefulWidget {
  const _EditProfileView();

  @override
  State<_EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<_EditProfileView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  /// The chosen governorate key (for example 'cairo').
  String? _governorate;

  @override
  void initState() {
    super.initState();

    // The fields start with the student's current data.
    final UserModel? user = context.read<AuthCubit>().state.user;
    _nameController = TextEditingController(text: user?.fullName);
    _emailController = TextEditingController(text: user?.email);
    _phoneController = TextEditingController(text: user?.phone);

    // Only a known governorate can be preselected in the dropdown.
    final String? saved = user?.governorate;
    _governorate = governorateKeys.contains(saved) ? saved : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    final EditProfileCubit cubit = context.read<EditProfileCubit>();

    if (cubit.state.status == SubmitStatus.loading) return;
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    cubit.save(
      fullName: _nameController.text,
      phone: _phoneController.text,
      governorate: _governorate!, // The validator guarantees it is not null.
    );
  }

  void _onStateChanged(BuildContext context, EditProfileState state) {
    final l10n = context.l10n;

    if (state.status == SubmitStatus.success) {
      // The new data shows everywhere in the app.
      context.read<AuthCubit>().updateUser(state.user!);
      showAppSnackBar(context, l10n.profileUpdated);
      context.pop();
    } else if (state.status == SubmitStatus.failure) {
      showAppSnackBar(context, state.error!.localized(l10n));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<EditProfileCubit, EditProfileState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        final bool isLoading = state.status == SubmitStatus.loading;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.editProfileTitle)),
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
                        AppTextField(
                          label: l10n.fieldFullName,
                          hint: l10n.hintFullName,
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          enabled: !isLoading,
                          validator: (value) =>
                              Validators.fullName(value, l10n),
                        ),
                        const SizedBox(height: AppSpacing.lg),

                        // The email is shown but cannot be changed here.
                        AppTextField(
                          label: l10n.fieldEmail,
                          hint: l10n.hintEmail,
                          controller: _emailController,
                          enabled: false,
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
                          initialValue: _governorate,
                          items: [
                            for (final String key in governorateKeys)
                              DropdownMenuItem(
                                value: key,
                                child: Text(l10n.governorateName(key)),
                              ),
                          ],
                          onChanged: (value) => _governorate = value,
                          validator: (value) =>
                              Validators.required(value, l10n),
                        ),
                        const SizedBox(height: AppSpacing.xxl),

                        AppButton(
                          label: l10n.saveChanges,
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
