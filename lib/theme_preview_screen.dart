import 'package:flutter/material.dart';

import 'core/constants/app_spacing.dart';
import 'core/theme/theme_extensions.dart';

/// TEMPORARY screen to check colors, fonts and components.
/// It will be deleted in Phase 2B.
class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({
    super.key,
    required this.isDark,
    required this.isArabic,
    required this.onDarkChanged,
    required this.onArabicChanged,
  });

  final bool isDark;
  final bool isArabic;
  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<bool> onArabicChanged;

  String _tr(String ar, String en) => isArabic ? ar : en;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Code Zone')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Text(
            _tr('ماذا ستتعلّم اليوم؟', 'What will you learn today?'),
            style: context.text.headlineLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            _tr('كل خطوة، معرفة جديدة.', 'Every step, new knowledge.'),
            style: context.text.bodySmall,
          ),
          const SizedBox(height: AppSpacing.xl),

          // Switches
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(_tr('الوضع الداكن', 'Dark mode')),
                  value: isDark,
                  onChanged: onDarkChanged,
                ),
                const Divider(),
                SwitchListTile(
                  title: Text(_tr('اللغة العربية', 'Arabic language')),
                  value: isArabic,
                  onChanged: onArabicChanged,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Color palette
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              _ColorBox(color: colors.primary, label: 'primary'),
              _ColorBox(color: colors.primaryContainer, label: 'container'),
              _ColorBox(color: colors.tertiary, label: 'accent'),
              _ColorBox(color: colors.tertiaryContainer, label: 'accent bg'),
              _ColorBox(color: colors.error, label: 'error'),
              _ColorBox(color: colors.errorContainer, label: 'error bg'),
              _ColorBox(color: colors.surface, label: 'surface'),
              _ColorBox(color: colors.onSurfaceVariant, label: 'secondary'),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Sample course card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 90,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'x² + 2x + 1',
                      style: context.text.headlineMedium?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    _tr('أساسيات الرياضيات', 'Math basics'),
                    style: context.text.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    _tr('٢٥٠ ج.م', '250 EGP'),
                    style: context.text.titleMedium?.copyWith(
                      color: colors.tertiary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const LinearProgressIndicator(value: 0.4),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Text field
          TextField(
            decoration: InputDecoration(
              hintText: _tr('example@email.com', 'example@email.com'),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Buttons
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: Text(_tr('تسجيل الدخول', 'Log in')),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonal(
              onPressed: () {},
              child: Text(_tr('متابعة التعلّم', 'Continue learning')),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              child: Text(_tr('إلغاء', 'Cancel')),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(_tr('نسيت كلمة المرور؟', 'Forgot password?')),
          ),
          const SizedBox(height: AppSpacing.md),

          // Logout style
          Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            decoration: BoxDecoration(
              color: colors.errorContainer,
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            alignment: Alignment.center,
            child: Text(
              _tr('تسجيل الخروج', 'Log out'),
              style: context.text.titleMedium?.copyWith(color: colors.error),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (_) {},
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            label: _tr('الكورسات', 'Courses'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.credit_card_outlined),
            label: _tr('اشتراكاتي', 'My courses'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: _tr('الحساب', 'Account'),
          ),
        ],
      ),
    );
  }
}

/// Small colored square with a label, used for the palette preview.
class _ColorBox extends StatelessWidget {
  const _ColorBox({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppRadius.small),
            border: Border.all(color: context.colors.outline),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: context.text.bodySmall),
      ],
    );
  }
}