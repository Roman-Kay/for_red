import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/profile/profile_edit_bloc/profile_edit_bloc.dart';
import 'package:bf_azim/bloc/profile/profile_settings_form.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/profile/profile_settigs_form.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/widgets/bars/navigation_bar.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar_row.dart';
import 'package:bf_azim/ui/widgets/buttons/bool_button.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/function.dart';
import 'package:bf_azim/utils/mask_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

@RoutePage()
class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  final TextEditingController controllerName = TextEditingController(text: name);
  late final TextEditingController controllerPhone;
  final TextEditingController controllerEmail = TextEditingController(text: email);

  @override
  void initState() {
    super.initState();
    // Форматируем телефон для маски (убираем первую 7, если есть, так как +7 в prefixIcon)
    String phoneForMask = phone;
    if (phoneForMask.isNotEmpty) {
      final digitsOnly = cleanPhoneNumber(phoneForMask);
      if (digitsOnly.startsWith('7') && digitsOnly.length >= 11) {
        phoneForMask = digitsOnly.substring(1);
      } else if (digitsOnly.startsWith('8') && digitsOnly.length >= 11) {
        phoneForMask = digitsOnly.substring(1);
      } else if (digitsOnly.length >= 10) {
        phoneForMask = digitsOnly.length > 10 ? digitsOnly.substring(digitsOnly.length - 10) : digitsOnly;
      }
      // Применяем форматирование маски
      if (phoneForMask.length >= 3) {
        String formatted = '';
        for (int i = 0; i < phoneForMask.length && i < 10; i++) {
          if (i == 3) {
            formatted += ' ${phoneForMask[i]}';
          } else if (i == 6) {
            formatted += '-${phoneForMask[i]}';
          } else if (i == 8) {
            formatted += '-${phoneForMask[i]}';
          } else {
            formatted += phoneForMask[i];
          }
        }
        phoneForMask = formatted;
      }
    }
    controllerPhone = TextEditingController(text: phoneForMask);
  }

  @override
  void dispose() {
    controllerName.dispose();
    controllerPhone.dispose();
    controllerEmail.dispose();
    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    emailFocusNode.dispose();
    super.dispose();
  }

  final FocusNode nameFocusNode = FocusNode();

  final FocusNode phoneFocusNode = FocusNode();

  final FocusNode emailFocusNode = FocusNode();

  bool _isValidEmail(String email) {
    if (email.isEmpty) return false;
    // Более строгая валидация email: проверяем наличие @, точки после @, и минимум 2 символа после последней точки
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');
    return emailRegex.hasMatch(email.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ProfileSettingsForm()),
          BlocProvider(create: (context) => ProfileEditBloc()),
        ],
        child: BlocListener<ProfileEditBloc, ProfileEditState>(
          listener: (context, editState) async {
            if (editState is ProfileEditSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(editState.message), backgroundColor: AppColors.blueColor, duration: const Duration(seconds: 2)),
              );
              // Обновляем глобальные переменные
              final formState = context.read<ProfileSettingsForm>().state;
              name = formState.name;
              phone = formState.phone;
              email = formState.email;

              // Сохраняем email в хранилище
              const storage = FlutterSecureStorage();
              if (formState.email.isNotEmpty) {
                await storage.write(key: 'user_email', value: formState.email);
              }

              tabsRouter.setActiveIndex(0);

              await context.router.replaceAll([CustomBottomBarRoute()]);
            } else if (editState is ProfileEditError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(editState.message), backgroundColor: AppColors.redDDColor, duration: const Duration(seconds: 3)),
              );
            }
          },
          child: BlocBuilder<ProfileSettingsForm, ProfileSettigsFormItem>(
            builder: (context, state) {
              // Проверяем, что все поля заполнены (валидность email проверяем только при нажатии)
              final bool isNameFilled = state.name.trim().isNotEmpty;
              // Проверяем телефон: либо через маску, либо просто что есть хотя бы 10 цифр
              final String phoneDigits = cleanPhoneNumber(state.phone);
              final bool isPhoneFilled = PhoneMaskFormatter.isComplete(state.phone) || phoneDigits.length >= 10;
              final bool isEmailFilled = state.email.trim().isNotEmpty;
              final bool allFieldsFilled = isNameFilled && isPhoneFilled && isEmailFilled;

              // Проверяем, были ли изменения (нормализуем телефон для сравнения)
              final String normalizedStatePhone = cleanPhoneNumber(state.phone);
              final String normalizedGlobalPhone = cleanPhoneNumber(phone);
              // Убираем первую 7 из обоих для корректного сравнения
              final String statePhoneForCompare = normalizedStatePhone.startsWith('7') && normalizedStatePhone.length >= 11
                  ? normalizedStatePhone.substring(1)
                  : normalizedStatePhone.length > 10
                  ? normalizedStatePhone.substring(normalizedStatePhone.length - 10)
                  : normalizedStatePhone;
              final String globalPhoneForCompare = normalizedGlobalPhone.startsWith('7') && normalizedGlobalPhone.length >= 11
                  ? normalizedGlobalPhone.substring(1)
                  : normalizedGlobalPhone.length > 10
                  ? normalizedGlobalPhone.substring(normalizedGlobalPhone.length - 10)
                  : normalizedGlobalPhone;

              final bool hasChanges =
                  state.name.trim() != name.trim() || statePhoneForCompare != globalPhoneForCompare || state.email.trim() != email.trim();
              return SafeArea(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 16.h),
                        TopBar(label: 'Редактировать\nпрофиль'),
                        SizedBox(height: 8.h),
                        Expanded(
                          child: ListView(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            children: [
                              SizedBox(height: 8.h),
                              CustomTextField(
                                focusNode: nameFocusNode,
                                controller: controllerName,
                                hintText: 'Ваше имя',
                                onChanged: (name) => context.read<ProfileSettingsForm>().changeName(name),
                              ),
                              SizedBox(height: 8.h),
                              CustomTextField(
                                focusNode: phoneFocusNode,
                                controller: controllerPhone,
                                hintText: '999 123-12-34',
                                bigContentPadding: true,
                                smallPadingPrefixIcon: true,
                                prefixIcon: Text(
                                  '+7',
                                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.h, color: AppColors.blackColor, height: 1),
                                ),
                                inputFormatters: [PhoneMaskFormatter()],
                                keyboardType: TextInputType.phone,
                                onChanged: (phone) => context.read<ProfileSettingsForm>().changePhone(phone),
                              ),
                              SizedBox(height: 8.h),
                              CustomTextField(
                                focusNode: emailFocusNode,
                                controller: controllerEmail,
                                hintText: 'Почта',
                                onChanged: (email) => context.read<ProfileSettingsForm>().changeEmail(email),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      left: 16.w,
                      right: 16.w,
                      bottom: 16.h,
                      child: BlocBuilder<ProfileEditBloc, ProfileEditState>(
                        builder: (context, editState) {
                          final isLoading = editState is ProfileEditLoading;
                          return Column(
                            children: [
                              BoolButton(
                                onPressed: (allFieldsFilled && !isLoading && hasChanges)
                                    ? () {
                                        // Проверяем валидность email перед отправкой
                                        if (!_isValidEmail(state.email)) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Пожалуйста, введите корректный email адрес (например: example@mail.ru)'),
                                              backgroundColor: AppColors.redDDColor,
                                              duration: const Duration(seconds: 3),
                                            ),
                                          );
                                          return;
                                        }

                                        // Форматируем телефон для отправки
                                        String? formattedPhone;
                                        if (state.phone.isNotEmpty && PhoneMaskFormatter.isComplete(state.phone)) {
                                          final digitsOnly = cleanPhoneNumber(state.phone);
                                          if (digitsOnly.isNotEmpty) {
                                            if (digitsOnly.startsWith('7')) {
                                              formattedPhone = digitsOnly;
                                            } else if (digitsOnly.startsWith('8')) {
                                              formattedPhone = '7${digitsOnly.substring(1)}';
                                            } else {
                                              formattedPhone = '7$digitsOnly';
                                            }
                                          }
                                        }

                                        // Отправляем запрос на обновление профиля
                                        context.read<ProfileEditBloc>().add(
                                          ProfileEditRequested(
                                            name: state.name.isNotEmpty ? state.name : null,
                                            telephone: formattedPhone,
                                            lastName: null, // Можно добавить поле для фамилии если нужно
                                            email: state.email.isNotEmpty ? state.email : null,
                                            birthday: null, // Можно добавить поле для даты рождения если нужно
                                            address: null, // Можно добавить поле для адреса если нужно
                                          ),
                                        );
                                      }
                                    : null,
                                text: isLoading ? 'Сохранение...' : 'Сохранить',
                                canTap: allFieldsFilled && !isLoading && hasChanges,
                              ),
                              SizedBox(height: 8.h),
                              SizedBox(height: 8.h),
                              WidgetButton(
                                onPressed: isLoading
                                    ? null
                                    : () async {
                                        // Очищаем все данные из хранилища
                                        const storage = FlutterSecureStorage();
                                        await storage.delete(key: 'auth_token');
                                        await storage.delete(key: 'user_id');
                                        await storage.delete(key: 'user_telephone');
                                        await storage.delete(key: 'user_email');

                                        // Очищаем глобальные переменные
                                        name = '';
                                        phone = '';
                                        email = '';

                                        // Перенаправляем на главный экран
                                        if (context.mounted) {
                                          context.router.replaceAll([CustomBottomBarRoute()]);
                                        }
                                        tabsRouter.setActiveIndex(0);
                                      },
                                height: 56.h,
                                child: Text(
                                  'Выйти из аккаунта',
                                  style: TextStyle(
                                    color: isLoading ? AppColors.redE7Color.withValues(alpha: 0.5) : AppColors.redE7Color,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
