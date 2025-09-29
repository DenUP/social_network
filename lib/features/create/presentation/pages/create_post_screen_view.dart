import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_your_tales/core/extensions/context_extensions.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/widgets/custom_button.dart';
import 'package:share_your_tales/core/widgets/custom_text_field.dart';
import 'package:share_your_tales/features/create/presentation/bloc/create_post_bloc.dart';

@RoutePage()
class CreatePostScreenView extends StatefulWidget {
  const CreatePostScreenView({super.key});

  @override
  State<CreatePostScreenView> createState() => _CreatePostScreenViewState();
}

class _CreatePostScreenViewState extends State<CreatePostScreenView> {
  XFile? _image;
  final _titleController = TextEditingController();
  final _postController = TextEditingController();

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _image = image;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _postController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorStyle = context.appColors;
    final textStyles = context.textStyles;
    return BlocConsumer<CreatePostBloc, CreatePostState>(
      listener: (context, state) {
        if (state is CreatePostSuccess) {
          context.router.replaceAll([MainRoute()]);
        }
      },
      builder: (context, state) {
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
              'Create post',
              style: textStyles.headlineLarge?.copyWith(
                color: colorStyle.textPrimary,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  _titleController.clear();
                  _postController.clear();
                  setState(() {
                    _image = null;
                  });
                },
                icon: SvgPicture.asset(
                  'assets/icons/x-mark.svg',
                  colorFilter: ColorFilter.mode(
                    colorStyle.iconPrimary,
                    BlendMode.srcATop,
                  ),
                ),
              ),
            ],
          ),

          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 30, 16, 52),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: _image == null
                        ? DottedBorder(
                            options: RoundedRectDottedBorderOptions(
                              color: colorStyle.borderDefault,
                              radius: Radius.circular(24),
                              dashPattern: [10, 10],
                              strokeWidth: 1.5,
                            ),

                            child: Container(
                              width: double.infinity,
                              height: 166,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: colorStyle.bgSeconday,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(
                                    width: 40,
                                    'assets/icons/cloud-arrow-up.svg',
                                    colorFilter: ColorFilter.mode(
                                      colorStyle.iconAccent,
                                      BlendMode.srcATop,
                                    ),
                                  ),

                                  SizedBox(height: 8),
                                  Text(
                                    "Upload your photo here",
                                    style: textStyles.bodySmall?.copyWith(
                                      color: colorStyle.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : Container(
                            width: double.infinity,
                            height: 166,
                            decoration: BoxDecoration(
                              color: colorStyle.bgSeconday,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),

                              child: Image.file(
                                File(_image!.path),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                          ),
                  ),
                  SizedBox(height: 20),
                  CustomTextField(
                    title: 'Title',
                    hintText: 'Enter title of post',
                    controller: _titleController,
                    onChanged: (value) => _updateCanPublish(),
                  ),
                  SizedBox(height: 20),
                  CustomTextField(
                    title: 'Post',
                    hintText: 'Enter your post',
                    controller: _postController,
                    isMultiline: true,
                    onChanged: (value) => _updateCanPublish(),
                  ),
                  SizedBox(height: 52),
                  CustomButton(
                    isLoading: state is CreatePostLoading,
                    title: 'Publish',
                    onTap: !_canPublish || state is CreatePostLoading
                        ? null
                        : () {
                            context.read<CreatePostBloc>().add(
                              CreatePostAddEvent(
                                title: _titleController.text,
                                description: _postController.text,
                                mediaUrl: File(_image!.path),
                              ),
                            );
                          },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  bool _canPublish = false;
  void _updateCanPublish() {
    setState(() {
      _canPublish =
          _titleController.text.trim().isNotEmpty &&
          _postController.text.trim().length >= 40 &&
          _image != null;
    });
  }
}
