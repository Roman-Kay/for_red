import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/help/help_choose_text_list.dart';
import 'package:bf_azim/bloc/help/help_send_bloc/help_send_bloc.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/help/components/choose_category.dart';
import 'package:bf_azim/ui/widgets/buttons/bool_button.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/function.dart';
import 'package:bf_azim/utils/mask_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final List<String> listOfHelpCategoryName = [
  'Прямые денежные выплаты',
  'Оплата лечений, операций, лекарств',
  'Лекарства и медоборудование',
  'Прямые денежные выплаты',
];

@RoutePage()
class HelpMainScreen extends StatefulWidget {
  const HelpMainScreen({super.key});

  @override
  State<HelpMainScreen> createState() => _HelpMainScreenState();
}

class _HelpMainScreenState extends State<HelpMainScreen> {
  late final List<TextfieldItem> listOfTextfieldItem;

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

    listOfTextfieldItem = [
      TextfieldItem(
        controller: TextEditingController(text: name),
        hintText: 'Ваше имя',
        focusNode: FocusNode(),
      ),
      TextfieldItem(
        controller: TextEditingController(text: email),
        hintText: 'Почта',
        focusNode: FocusNode(),
      ),
      TextfieldItem(
        controller: TextEditingController(text: phoneForMask),
        hintText: 'Телефон',
        focusNode: FocusNode(),
      ),
      TextfieldItem(controller: TextEditingController(), hintText: 'Ваш комментарий', focusNode: FocusNode(), multiLines: true),
    ];
  }

  @override
  void dispose() {
    for (var item in listOfTextfieldItem) {
      item.controller.dispose();
      item.focusNode.dispose();
    }
    super.dispose();
  }

  bool _isValidEmail(String email) {
    if (email.isEmpty) return false;
    // Более строгая валидация email: проверяем наличие @, точки после @, и минимум 2 символа после последней точки
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');
    return emailRegex.hasMatch(email.trim());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final helpChooseTextList = HelpChooseTextList();
            // Инициализируем данные из контроллеров
            WidgetsBinding.instance.addPostFrameCallback((_) {
              helpChooseTextList.changeChooseText(index: 1, text: listOfTextfieldItem[0].controller.text);
              helpChooseTextList.changeChooseText(index: 2, text: listOfTextfieldItem[1].controller.text);
              helpChooseTextList.changeChooseText(index: 3, text: listOfTextfieldItem[2].controller.text);
            });
            return helpChooseTextList;
          },
        ),
        BlocProvider(create: (context) => HelpSendBloc()),
      ],
      child: BlocListener<HelpSendBloc, HelpSendState>(
        listener: (context, sendState) {
          if (sendState is HelpSendSuccess) {
            // Сбрасываем все поля
            final helpChooseTextList = context.read<HelpChooseTextList>();
            helpChooseTextList.reset();

            // Очищаем контроллеры текстовых полей
            for (var textfieldItem in listOfTextfieldItem) {
              textfieldItem.controller.clear();
              textfieldItem.focusNode.unfocus();
            }

            // Переход на экран успеха
            context.router.push(HelpSuccessRoute());
          } else if (sendState is HelpSendError) {
            // Показываем ошибку
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(sendState.message), backgroundColor: AppColors.redDDColor, duration: const Duration(seconds: 3)),
            );
          }
        },
        child: SafeArea(
          child: BlocBuilder<HelpChooseTextList, List<String>>(
            builder: (context, chooseList) {
              return BlocBuilder<HelpSendBloc, HelpSendState>(
                builder: (context, sendState) {
                  final isLoading = sendState is HelpSendLoading;
                  final helpChooseTextList = context.read<HelpChooseTextList>();
                  bool allChoosen = chooseList.every((element) => element != '') && helpChooseTextList.selectedCategory != null;

                  return Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 28.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              'Запросить помощь',
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.sp, color: AppColors.blackColor),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Expanded(
                            child: ListView(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              children: [
                                SizedBox(height: 8.h),
                                ChooseCategory(chooseList: chooseList),
                                SizedBox(height: 8.h),
                                Column(
                                  spacing: 8.h,
                                  children: List.generate(listOfTextfieldItem.length, (index) {
                                    final TextfieldItem textfieldItem = listOfTextfieldItem[index];
                                    final bool isPhoneField = index == 2; // Телефон - третий элемент (index 2)
                                    return CustomTextField(
                                      focusNode: textfieldItem.focusNode,
                                      onChanged: (val) {
                                        context.read<HelpChooseTextList>().changeChooseText(index: index + 1, text: val);
                                      },
                                      controller: textfieldItem.controller,
                                      bigContentPadding: true,
                                      smallPadingPrefixIcon: isPhoneField,
                                      prefixIcon: isPhoneField
                                          ? Text(
                                              '+7',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16.sp,
                                                color: AppColors.blackColor,
                                                height: 1,
                                              ),
                                            )
                                          : null,
                                      inputFormatters: isPhoneField ? [PhoneMaskFormatter()] : null,
                                      keyboardType: isPhoneField ? TextInputType.phone : null,
                                      hintColor: AppColors.grey50Color,
                                      hintText: textfieldItem.hintText,
                                      multiLines: textfieldItem.multiLines,
                                      enabled: !isLoading,
                                    );
                                  }),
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
                        child: BoolButton(
                          onPressed: (allChoosen && !isLoading)
                              ? () {
                                  // Собираем данные из формы
                                  final category = helpChooseTextList.selectedCategory;
                                  if (category == null) return;

                                  // Проверяем валидность email перед отправкой
                                  final emailText = chooseList[2];
                                  if (emailText.isNotEmpty && !_isValidEmail(emailText)) {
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
                                  final phoneText = chooseList[3];
                                  if (phoneText.isNotEmpty && PhoneMaskFormatter.isComplete(phoneText)) {
                                    final digitsOnly = cleanPhoneNumber(phoneText);
                                    if (digitsOnly.isNotEmpty) {
                                      if (digitsOnly.startsWith('7')) {
                                        formattedPhone = digitsOnly;
                                      } else if (digitsOnly.startsWith('8')) {
                                        formattedPhone = '7${digitsOnly.substring(1)}';
                                      } else {
                                        formattedPhone = '7$digitsOnly';
                                      }
                                    }
                                  } else if (phoneText.isNotEmpty) {
                                    // Если маска не полная, но есть текст, пытаемся форматировать
                                    final digitsOnly = cleanPhoneNumber(phoneText);
                                    if (digitsOnly.isNotEmpty) {
                                      if (digitsOnly.startsWith('7')) {
                                        formattedPhone = digitsOnly;
                                      } else if (digitsOnly.startsWith('8')) {
                                        formattedPhone = '7${digitsOnly.substring(1)}';
                                      } else if (digitsOnly.length >= 10) {
                                        formattedPhone = '7$digitsOnly';
                                      }
                                    }
                                  }

                                  // chooseList[1] - имя, chooseList[2] - почта, chooseList[3] - телефон, chooseList[4] - комментарий
                                  context.read<HelpSendBloc>().add(
                                    HelpSendRequested(
                                      type: category.value,
                                      name: chooseList[1],
                                      telephone: formattedPhone ?? phoneText,
                                      email: chooseList[2],
                                      message: chooseList[4],
                                    ),
                                  );
                                }
                              : null,
                          text: isLoading ? 'Отправка...' : 'Запросить помощь',
                          canTap: allChoosen && !isLoading,
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
