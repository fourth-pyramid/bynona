import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/custom_snack_bar.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/setting_profile/service/profile_service.dart';
import 'package:bynona/features/setting_profile/view_model/profile_cubit/profile_cubit.dart';
import 'package:bynona/features/setting_profile/widget/change_adress.dart';
import 'package:bynona/features/setting_profile/widget/change_name.dart';
import 'package:bynona/features/setting_profile/widget/change_password.dart';
import 'package:bynona/features/setting_profile/widget/change_phone_number.dart';
import 'package:bynona/features/setting_profile/widget/setting_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

class SettingProfileView extends StatelessWidget {
  const SettingProfileView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) {
      final cubit = ProfileCubit(ProfileService());
      unawaited(cubit.getProfile());
      return cubit;
    },
    child: const _SettingProfileViewBody(),
  );
}

class _SettingProfileViewBody extends StatefulWidget {
  const _SettingProfileViewBody();

  @override
  State<_SettingProfileViewBody> createState() =>
      _SettingProfileViewBodyState();
}

class _SettingProfileViewBodyState extends State<_SettingProfileViewBody> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.edit_profile_text)),
    body: InternetStateManager(
      onRestoreInternetConnection: () =>
          context.read<ProfileCubit>().getProfile(),
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoaded) {
            // No local state to update anymore
          } else if (state is ProfileUpdated) {
            CustomSnackBar.show(context, state.message);
          } else if (state is ProfileError) {
            CustomSnackBar.show(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(12.toH),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SettingItem(
                          title: context.l10n.chang_text,
                          subtitle: context.l10n.change_name_text,
                          icon: Icons.person,
                          onTap: () {
                            if (state is ProfileLoaded) {
                              unawaited(
                                navigateWithTransition<void>(
                                  context,
                                  ChangeName(
                                    firstName: state.user.firstName,
                                    lastName: state.user.lastName,
                                  ),
                                  type: TransitionType.fade,
                                ),
                              );
                            }
                          },
                        ),

                        SizedBox(height: 12.toH),
                        SettingItem(
                          title: context.l10n.change_phone_number_text,
                          subtitle: context.l10n.change_phone_persnol_text,
                          icon: Icons.phone,
                          onTap: () {
                            unawaited(
                              navigateWithTransition<void>(
                                context,
                                const ChangePhoneNumber(),
                                type: TransitionType.fade,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 12.toH),
                        SettingItem(
                          title: context.l10n.change_password_text,
                          subtitle: context.l10n.change_your_password_text,
                          icon: Icons.lock,
                          onTap: () {
                            unawaited(
                              navigateWithTransition<void>(
                                context,
                                const ChangePasswordSetting(),
                                type: TransitionType.fade,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 12.toH),
                        SettingItem(
                          title: context.l10n.addresses_text,
                          subtitle: context.l10n.edit_address_text,
                          icon: Icons.location_on,
                          onTap: () {
                            unawaited(
                              navigateWithTransition<void>(
                                context,
                                const ChangeAddress(),
                                type: TransitionType.fade,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}
