import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/core/utils/input_validators.dart';
import 'package:gym_app/features/auth/presentation/controllers/session_controller.dart';
import 'package:gym_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_button.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/app_text_field.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'demo@gymapp.com');
  final _passwordController = TextEditingController(text: '123456');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final failure = await ref.read(sessionControllerProvider.notifier).signIn(
          email: _emailController.text,
          password: _passwordController.text,
        );

    if (!mounted) {
      return;
    }

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sessionState = ref.watch(sessionControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

            return SingleChildScrollView(
              padding: spec.pagePadding(),
              child: AppPageContent(
                maxWidth: 540,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.lg),
                    const AuthHeader(
                      title: 'Treine com contexto, nao no escuro.',
                      subtitle:
                          'Entre com sua conta para registrar treinos, acompanhar metricas e evoluir com clareza.',
                    )
                        .animate()
                        .fadeIn(duration: 280.ms)
                        .slideY(begin: 0.08),
                    const SizedBox(height: AppSpacing.xxl),
                    AppSurface(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            AppTextField(
                              controller: _emailController,
                              label: 'E-mail',
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.email],
                              validator: InputValidators.email,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            AppTextField(
                              controller: _passwordController,
                              label: 'Senha',
                              textInputAction: TextInputAction.done,
                              obscureText: _obscurePassword,
                              autofillHints: const [AutofillHints.password],
                              validator: InputValidators.password,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                ),
                              ),
                              onFieldSubmitted: (_) => _submit(),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppButton(
                              label: 'Entrar',
                              onPressed: _submit,
                              isLoading: sessionState.isSubmitting,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            AppButton(
                              label: 'Esqueci minha senha',
                              onPressed: () => context.push('/forgot-password'),
                              variant: AppButtonVariant.text,
                            ),
                          ],
                        ),
                      ),
                    )
                        .animate(delay: 80.ms)
                        .fadeIn(duration: 320.ms)
                        .slideY(begin: 0.1),
                    const SizedBox(height: AppSpacing.lg),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text('Ainda nao tem conta?'),
                        TextButton(
                          onPressed: () => context.push('/register'),
                          child: const Text('Criar agora'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
