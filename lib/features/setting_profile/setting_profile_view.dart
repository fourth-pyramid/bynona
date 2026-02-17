import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../core/utils/context_extensions.dart';
import '../../core/utils/custom_snack_bar.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import 'service/profile_service.dart';
import 'view_model/profile_cubit/profile_cubit.dart';
import 'widget/change_adress.dart';
import 'widget/change_name.dart';
import 'widget/change_password.dart';
import 'widget/change_phone_number.dart';
import 'widget/setting_item.dart';

class SettingProfileView extends StatelessWidget {
  const SettingProfileView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => ProfileCubit(ProfileService())..getProfile(),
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
                              navigateWithTransition(
                                context,
                                ChangeName(
                                  firstName: state.user.firstName,
                                  lastName: state.user.lastName,
                                ),
                                type: TransitionType.fade,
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
                            navigateWithTransition(
                              context,
                              const ChangePhoneNumber(),
                              type: TransitionType.fade,
                            );
                          },
                        ),
                        SizedBox(height: 12.toH),
                        SettingItem(
                          title: context.l10n.change_password_text,
                          subtitle: context.l10n.change_your_password_text,
                          icon: Icons.lock,
                          onTap: () {
                            navigateWithTransition(
                              context,
                              const ChangePasswordSetting(),
                              type: TransitionType.fade,
                            );
                          },
                        ),
                        SizedBox(height: 12.toH),
                        SettingItem(
                          title: context.l10n.addresses_text,
                          subtitle: context.l10n.edit_address_text,
                          icon: Icons.location_on,
                          onTap: () {
                            navigateWithTransition(
                              context,
                              const ChangeAddress(),
                              type: TransitionType.fade,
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
