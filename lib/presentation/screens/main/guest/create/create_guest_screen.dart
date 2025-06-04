import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateGuestScreen extends StatefulWidget {
  const CreateGuestScreen({super.key});

  @override
  State<CreateGuestScreen> createState() => _CreateGuestScreenState();
}

class _CreateGuestScreenState extends State<CreateGuestScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateGuestCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.guest,
      builder: (context, snapshot, child) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: snapshot != null
                ? context.strings.guestSummary
                : context.strings.addGuest,
            onBack: () => context.pop(snapshot),
          ),
          body: child ?? SizedBox.shrink(),
        );
      },
      child: BlocBuilder<CreateGuestCubit, CreateGuestState>(
        buildWhen: (_, state) {
          return state.maybeWhen(submit: () => false, orElse: () => true);
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            orElse: () => SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GuestCompanionWidget(
                      firstname: cubit.firstname,
                      lastname: cubit.lastname,
                      status: cubit.status,
                      details: cubit.details,
                      age: cubit.age,
                      gender: cubit.gender,
                      ageGroup: cubit.ageGroup,
                      table: cubit.table,
                      menu: cubit.menu,
                      event: cubit.event,
                      tags: cubit.tags,
                    ),
                    SizedBox(height: 10),
                    GuestCompanionsListWidget(),
                    SizedBox(height: 10),
                    GuestRelationshipsWidget(),
                    SizedBox(height: 10),
                    _GuestAddressWidget(),
                    SizedBox(height: 10),
                    _GuestNotesWidget(),
                    SizedBox(height: 10),
                    GuestAccommodationsWidget(),
                    SizedBox(height: 10),
                    GuestExtraFieldsWidget(),
                    SizedBox(height: 10),
                    GuestGiftWidget(),
                    SizedBox(height: 10),
                    _AttachmentWidget(),
                    SizedBox(height: 32),
                    _ButtonContainerWidget(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ButtonContainerWidget extends StatelessWidget {
  const _ButtonContainerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return BlocBuilder<CreateGuestCubit, CreateGuestState>(
      builder: (context, state) {
        return Column(
          children: [
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              state: state.maybeWhen(
                submit: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onCreateGuest(context),
            ),
            ...cubit.guest.value != null
                ? [
                    SizedBox(height: 16),
                    TextButton.icon(
                      label: Text(context.strings.deleteMainGuest),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          AppColors.cRed,
                          BlendMode.srcIn,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () {
                        cubit.onDeleteGuest(context, cubit.guest.value?.id);
                      },
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}

class _GuestAddressWidget extends StatelessWidget {
  const _GuestAddressWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return InputTextWidget(
      controller: cubit.address,
      hintText: context.strings.address,
      prefixIcon: Icon(Icons.location_on_outlined),
      textInputAction: TextInputAction.next,
    );
  }
}

class _GuestNotesWidget extends StatelessWidget {
  const _GuestNotesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return InputTextWidget(
      controller: cubit.notes,
      hintText: context.strings.notes,
      prefixIcon: SvgPicture.asset(AppIcons.icNote),
      textInputAction: TextInputAction.next,
    );
  }
}

class _AttachmentWidget extends StatelessWidget {
  const _AttachmentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: cubit.attachments,
          builder: (context, snapshot, _) {
            return snapshot.isNotEmpty
                ? ListView.separated(
                    itemCount: snapshot.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) => SizedBox(height: 10),
                    padding: EdgeInsets.only(bottom: 16),
                    itemBuilder: (context, index) {
                      final item = snapshot[index];

                      return _AttachmentItemWidget(
                        key: ValueKey(item),
                        index: index,
                        filePath: item,
                        onView: () => ImageViewRoutes(item).push<void>(context),
                        onDelete: () {
                          final items = [...snapshot]..removeAt(index);
                          cubit.attachments.value = items;
                        },
                      );
                    },
                  )
                : SizedBox.shrink();
          },
        ),
        TextButton.icon(
          onPressed: () => cubit.onSelectImage(context),
          icon: Icon(Icons.add_circle_outline, size: 25),
          label: Text(
            context.strings.addAttachment,
            style: context.textStyles.textStyle16.copyWith(
              color: AppColors.cTextBlue,
            ),
          ),
        ),
      ],
    );
  }
}

class _AttachmentItemWidget extends StatelessWidget {
  const _AttachmentItemWidget({
    super.key,
    required this.filePath,
    required this.index,
    required this.onView,
    required this.onDelete,
  });

  final String filePath;
  final int index;
  final VoidCallback onView;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Container(
              color: AppColors.cDivider,
              child: _AttachmentImageWidget(filePath: filePath),
            ),
          ),
          SizedBox(width: 14),
          Text(
            '${context.strings.attachment} ${index + 1}',
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w500,
              height: 1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Spacer(),
          IconButton(
            icon: SvgPicture.asset(AppIcons.icPasswordVisible),
            style: IconButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onView,
          ),
          IconButton(
            icon: SvgPicture.asset(AppIcons.icDelete),
            style: IconButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _AttachmentImageWidget extends StatelessWidget {
  const _AttachmentImageWidget({required this.filePath});

  final String filePath;

  @override
  Widget build(BuildContext context) {
    if (filePath.startsWith('http') || filePath.startsWith('https')) {
      return CachedNetworkImage(
        imageUrl: filePath + '122',
        fit: BoxFit.cover,
        height: 40,
        width: 40,
        cacheManager: CachedNetworkImageProvider.defaultCacheManager,
        progressIndicatorBuilder: (context, url, downloadProgress) {
          return Center(child: LoadingWidget(size: ProgressSize.small));
        },
        errorWidget: (context, url, error) {
          return const Center(
            child: Icon(Icons.error, size: 26, color: Colors.red),
          );
        },
      );
    }

    return Image.file(
      File(filePath),
      width: 40,
      height: 40,
      fit: BoxFit.cover,
      errorBuilder: (context, url, error) {
        return SizedBox(
          width: 40,
          height: 40,
          child: const Center(
            child: Icon(Icons.error, size: 26, color: Colors.red),
          ),
        );
      },
    );
  }
}
