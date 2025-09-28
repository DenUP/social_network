import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/extensions/context_extensions.dart';
import 'package:share_your_tales/core/widgets/custom_avatar.dart';
import 'package:share_your_tales/core/widgets/custom_radio_button.dart';
import 'package:share_your_tales/core/widgets/custom_text_field.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/utils/auth_validators.dart';
import 'package:share_your_tales/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:share_your_tales/features/profile/presentation/widgets/show_data_picker.dart';
import 'package:share_your_tales/features/profile/presentation/widgets/show_dialog_avatar.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _keyForm = GlobalKey<FormState>();
  int? _selectValue;

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _surNameController = TextEditingController();
  final _bDatController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  String? entityUrlPhoto;
  String? urlPhoto;
  File? avatarFile;
  bool deleteAvatar = false;

  void _updateController(User user) {
    setState(() {
      _firstNameController.text = user.firstName ?? '';
      _lastNameController.text = user.lastName ?? '';
      _surNameController.text = user.middleName ?? '';
      _bDatController.text = user.birthDate ?? '';
      _emailController.text = user.email;
      _phoneController.text = user.phone ?? '';
      _countryController.text = user.country ?? '';
      _selectValue = user.gender == 'MALE'
          ? 1
          : user.gender == 'FEMALE'
          ? 2
          : null;
      entityUrlPhoto = user.avatarUrl;
      if (avatarFile == null && !deleteAvatar) {
        urlPhoto = user.avatarUrl;
      }
    });
  }

  @override
  void initState() {
    super.initState();

    final state = context.read<ProfileBloc>().state;
    if (state is ProfileSuccess) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _updateController(state.user);
      });
    } else {
      context.read<ProfileBloc>().add(ProfileGetUserEvent());
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _surNameController.dispose();
    _bDatController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lightTheme = context.isLight;
    final colorStyle = context.appColors;
    final textStyles = context.textStyles;
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is! ProfileSuccess) {
          context.read<ProfileBloc>().add(ProfileGetUserEvent());
          return SizedBox();
        }

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                context.router.pop();
              },
              icon: SvgPicture.asset(
                'assets/icons/arrow-left.svg',
                colorFilter: ColorFilter.mode(
                  colorStyle.iconPrimary,
                  BlendMode.srcATop,
                ),
              ),
            ),
            centerTitle: true,
            title: Text(
              'Profile',
              style: textStyles.headlineLarge?.copyWith(
                color: colorStyle.textPrimary,
              ),
            ),
            actions: [
              TextButton(
                onPressed: state.hasChanges
                    ? () {
                        if (_keyForm.currentState!.validate()) {
                          // Скрываем клавиатуру
                          FocusScope.of(context).unfocus();
                          context.read<ProfileBloc>().add(
                            ProfileEditUserEvent(
                              email: _emailController.text,
                              firstName: _firstNameController.text,
                              lastName: _lastNameController.text,
                              middleName: _surNameController.text,
                              phone: _phoneController.text,
                              avatarUrl: entityUrlPhoto,
                              avatarFile: avatarFile,
                              deleteAvatar: deleteAvatar,
                              birthDate: _bDatController.text,
                              country: _countryController.text,
                              gender: _selectValue.toString(),
                            ),
                          );
                        }
                      }
                    : null,
                child: Text(
                  'Done',
                  style: textStyles.bodyMedium?.copyWith(
                    decoration: TextDecoration.underline,
                    color: state.hasChanges
                        ? colorStyle.textButtonAccentInitial
                        : colorStyle.textButtonAccentDisabled,
                  ),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  // Значение взяты из макета figma (Вокруг аватарки)
                  padding: const EdgeInsets.fromLTRB(107, 12, 107, 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () async {
                          final pathPhoto = await showDialogAvatar(
                            context,
                            avatarFile: avatarFile,
                            avatarUrl: urlPhoto,
                          );
                          setState(() {
                            if (pathPhoto == 'Delete') {
                              deleteAvatar = true;
                              urlPhoto = null;
                              avatarFile = null;
                            } else if (pathPhoto != null &&
                                pathPhoto.isNotEmpty) {
                              deleteAvatar = false;
                              avatarFile = File(pathPhoto);
                              urlPhoto = null;
                            }
                          });
                          _dispatchProfileChanged();
                        },
                        child: Stack(
                          children: [
                            CustomAvatar(
                              localAvatar: avatarFile?.path,
                              avatarUrl: urlPhoto,
                              radius: 80,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: lightTheme
                                    ? colorStyle.primaryInitial
                                    : colorStyle.secondaryPressed,
                                child: SvgPicture.asset(
                                  colorFilter: ColorFilter.mode(
                                    lightTheme ? Colors.white : Colors.black,
                                    BlendMode.srcATop,
                                  ),
                                  'assets/icons/camera.svg',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Form(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    key: _keyForm,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Personal info',
                          style: textStyles.bodyLarge?.copyWith(
                            color: colorStyle.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'First name',
                          hintText: 'Enter your first name',
                          controller: _firstNameController,
                          onChanged: (_) => _dispatchProfileChanged(),
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'Last name',
                          hintText: 'Enter your last name',
                          controller: _lastNameController,
                          onChanged: (_) => _dispatchProfileChanged(),
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'Surname',
                          hintText: 'Enter your surname',
                          controller: _surNameController,
                          onChanged: (_) => _dispatchProfileChanged(),
                        ),
                        SizedBox(height: 32),

                        // Gender
                        Text(
                          'Gender',
                          style: textStyles.bodyLarge?.copyWith(
                            color: colorStyle.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),
                        RadioGroup<int>(
                          groupValue: _selectValue,
                          onChanged: (value) {
                            setState(() {
                              _selectValue = value;
                            });
                            _dispatchProfileChanged();
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomRadioButton(
                                title: 'Male',
                                value: 1,
                                onTap: () {
                                  setState(() {
                                    _selectValue = 1;
                                  });
                                  _dispatchProfileChanged();
                                },
                              ),
                              CustomRadioButton(
                                title: 'Female',
                                value: 2,
                                onTap: () {
                                  setState(() {
                                    _selectValue = 2;
                                  });
                                  _dispatchProfileChanged();
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 32),
                        Text(
                          'Date of birth',
                          style: textStyles.bodyLarge?.copyWith(
                            color: colorStyle.textPrimary,
                          ),
                        ),
                        SizedBox(height: 10),
                        InkWell(
                          onTap: () async {
                            final pickedDate = await showDataPicker(context);
                            if (pickedDate != null) {
                              _bDatController.text =
                                  "${pickedDate.year}-"
                                  "${pickedDate.month.toString().padLeft(2, '0')}-"
                                  "${pickedDate.day.toString().padLeft(2, '0')}";
                              _dispatchProfileChanged();
                            }
                          },
                          child: AbsorbPointer(
                            // блокирует ввод текста руками
                            child: CustomTextField(
                              title: 'B-day',
                              hintText: 'Enter B-day',
                              controller: _bDatController,
                              onChanged: (_) => _dispatchProfileChanged(),
                            ),
                          ),
                        ),
                        // Account info
                        SizedBox(height: 32),
                        Text(
                          'Account info',
                          style: textStyles.bodyLarge?.copyWith(
                            color: colorStyle.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'E-mail',
                          hintText: 'Enter your e-mail',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            return validatorEmail(value);
                          },
                          onChanged: (_) => _dispatchProfileChanged(),
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'Phone number',
                          hintText: 'Enter your phone',
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            return validatorPhone(value);
                          },
                          onChanged: (_) => _dispatchProfileChanged(),
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'Country',
                          hintText: 'Enter your country',
                          controller: _countryController,
                          keyboardType: TextInputType.streetAddress,
                          onChanged: (_) => _dispatchProfileChanged(),
                        ),

                        // footer
                        SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _dispatchProfileChanged() {
    context.read<ProfileBloc>().add(
      ProfileChangedEvent(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        middleName: _surNameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        country: _countryController.text,
        birthDate: _bDatController.text,
        gender: _selectValue,
        avatarUrl: entityUrlPhoto,
        avatarFile: avatarFile,
        deleteAvatar: deleteAvatar,
      ),
    );
  }
}
