import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/custom_dialog_widget.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/app/widgets/primary_button.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/textfield_with_label.dart';
import 'package:taskmen/features/attendance/domain/usecase/do_attendance_usecase.dart';
import 'package:taskmen/features/attendance/presentation/bloc/chech_attendance_cubit/check_attendance_cubit.dart';
import 'package:taskmen/features/attendance/presentation/bloc/check_range_cubit/check_range_cubit.dart';
import 'package:taskmen/features/attendance/presentation/bloc/do_attendance_cubit/do_attendance_cubit.dart';
import 'package:taskmen/features/attendance/presentation/widgets/attendance_done_widget.dart';
import 'package:taskmen/features/attendance/presentation/widgets/location_services_widget.dart';
import 'package:taskmen/features/bottom_navigation/presentation/view/bottom_nav_view.dart';
import 'package:taskmen/features/checkin_visit/presentation/widgets/clock_widget.dart';
import 'package:taskmen/features/list_of_visit/presentation/widgets/locating_loading_widget.dart';
import 'package:taskmen/features/location/bloc/get_current_position_cubit/get_current_position_cubit.dart';

import '../../../../app/widgets/custom_text_widget.dart';
import '../../../../core/utils/global_definition.dart';
import '../../../../injection_container.dart';
import '../widgets/map_widget.dart';

class AttendanceView extends StatelessWidget {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<GetCurrentPositionCubit>()),
        BlocProvider(create: (context) => sl<CheckRangeCubit>()),
        BlocProvider(
          create: (context) =>
              sl<CheckAttendanceCubit>()..checkAttendance(type: 'in'),
        ),
        BlocProvider(create: (context) => sl<DoAttendanceCubit>()),
      ],
      child: const AttendancePage(),
    );
  }
}

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage>
    with SingleTickerProviderStateMixin {
  final _mapController = MapController();
  final TextEditingController _descriptionC = TextEditingController();
  bool isInRange = false;
  LatLng? _currentPosition;
  bool isClockOutState = false;

  @override
  void dispose() {
    _mapController.dispose();
    _descriptionC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: 'Kehadiran',
        actionIcons: [
          BlocBuilder<CheckAttendanceCubit, CheckAttendanceState>(
            builder: (context, state) {
              if (state is CheckAttendanceSuccess) {
                if (state.data?.inLat != null && state.data?.outLat != null) {
                  return const SizedBox();
                }
                return IconButton(
                  onPressed: () => context
                      .read<GetCurrentPositionCubit>()
                      .onGetCurrentLocation(),
                  icon: const Icon(Icons.my_location),
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: BlocConsumer<CheckAttendanceCubit, CheckAttendanceState>(
        listener: (context, state) {
          switch (state) {
            case CheckAttendanceSuccess():
              {
                if (state.data?.inLat == null || state.data?.outLat == null) {
                  context
                      .read<GetCurrentPositionCubit>()
                      .onGetCurrentLocation();
                }
              }
            default:
              null;
          }
        },
        builder: (context, state) {
          if (state is CheckAttendanceFailed) {
            return Center(child: Text(state.error.message));
          }
          if (state is CheckAttendanceSuccess) {
            if (state.data?.inLat != null && state.data?.outLat != null) {
              return AttendanceDoneWidget(data: state.data!);
            }

            return Stack(
              children: [
                mapConsumer(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    clockWidget(),
                    SizedBox(height: 16.h),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 350),
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        padding: EdgeInsets.only(
                          top: 24.h,
                          left: 24.w,
                          right: 24.w,
                          bottom: 24.h,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: kWhite,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.r),
                            topRight: Radius.circular(10.r),
                          ),
                        ),
                        child:
                            BlocBuilder<
                              CheckAttendanceCubit,
                              CheckAttendanceState
                            >(
                              builder: (context, state) {
                                switch (state) {
                                  case CheckAttendanceSuccess():
                                    {
                                      if (state.data?.inLat != null) {
                                        isClockOutState = true;
                                        return Column(
                                          children: [
                                            recordedAttendanceWidget(
                                              place: state.data?.inLocation,
                                              companyName: state
                                                  .data
                                                  ?.user
                                                  .company
                                                  ?.name,
                                              time: state.data?.createdAt,
                                            ),
                                            const SizedBox(height: 24),
                                            checkRangeBuilder(),
                                          ],
                                        );
                                      }
                                      return checkRangeBuilder();
                                    }

                                  default:
                                    CheckAttendanceInitial();
                                }
                                return const LoadingWidget();
                              },
                            ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          }
          return const LoadingWidget();
        },
      ),
    );
  }

  Column recordedAttendanceWidget({
    String? title,
    DateTime? time,
    String? companyName,
    String? place,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomTextWidget(
              text: title ?? 'Clock In',
              size: 20,
              weight: FontWeight.w600,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: place == 'office' ? kSemanticLightGreen : kPink,
              ),
              child: CustomTextWidget(
                text: place == 'office'
                    ? 'Dalam Jangkauan'
                    : 'Diluar Jangkauan',
                size: 12,
                weight: FontWeight.w600,
                color: place == 'office' ? kSemanticGreen : kSemanticRed,
              ),
            ),
          ],
        ),
        CustomTextWidget(
          text: 'Recorded ${DateFormat('HH:mm').format(time!.toLocal())}',
          size: 20,
          weight: FontWeight.w600,
        ),
        SizedBox(height: 8.h),
        CustomTextWidget(text: companyName ?? '', size: 16),
      ],
    );
  }

  Widget checkRangeBuilder() {
    return BlocBuilder<CheckRangeCubit, CheckRangeState>(
      builder: (context, state) {
        switch (state) {
          case CheckRangeSuccess():
            isInRange = state.data.range.contains('in');
            return Column(
              children: [
                !isInRange
                    ? Padding(
                        padding: EdgeInsets.only(bottom: 24.h),
                        child: TextFieldWithLabel(
                          controller: _descriptionC,
                          label: 'Keterangan',
                          maxLines: 3,
                        ),
                      )
                    : const SizedBox(),
                doAttendanceConsumer(),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      isInRange
                          ? 'assets/icons/check_icon.svg'
                          : 'assets/icons/ic_warning.svg',
                    ),
                    SizedBox(width: 4.w),
                    CustomTextWidget(
                      text: isInRange ? 'Dalam Jangkauan' : 'Diluar Jangkauan',
                    ),
                  ],
                ),
              ],
            );
          default:
            CheckRangeInitial();
        }
        return const SizedBox();
      },
    );
  }

  Widget doAttendanceConsumer() =>
      BlocConsumer<DoAttendanceCubit, DoAttendanceState>(
        listener: (context, state) {
          switch (state) {
            case ClockinSuccess():
              {
                showDialog(
                  context: context,
                  builder: (_) => SuccessDialog(
                    message: state.data.message,
                    onPressed: () => Navigator.pop(context),
                  ),
                ).then((value) {
                  if (context.mounted) {
                    context.read<CheckAttendanceCubit>().checkAttendance(
                      type: 'in',
                    );
                    _descriptionC.clear();
                  }
                });
              }
            case ClockOutSuccess():
              {
                showDialog(
                  context: context,
                  builder: (_) => SuccessDialog(
                    message: state.data.message,
                    onPressed: () => Navigator.pop(context),
                  ),
                ).then((value) {
                  if (context.mounted) {
                    context.read<CheckAttendanceCubit>().checkAttendance(
                      type: 'out',
                    );
                  }
                });
              }
            case ClockinFailed():
              {
                showDialog(
                  context: context,
                  builder: (_) => ErrorDialog(message: state.error.message),
                );
              }
            case ClockOutFailed():
              {
                showDialog(
                  context: context,
                  builder: (_) => ErrorDialog(message: state.error.message),
                );
              }
            default:
              DoAttendanceInitial();
          }
        },
        builder: (context, state) {
          return actionButtonWidget(
            isLoading: state is ClockinLoading || state is ClockOutLoading,
            title: (isInRange && isClockOutState)
                ? 'Clock Out'
                : (isInRange && isClockOutState == false)
                ? 'Clock In'
                : (!isInRange && isClockOutState)
                ? 'Out of Range Clock Out'
                : 'Out of Range Clock In',
            onPressed: () => isClockOutState
                ? context.read<DoAttendanceCubit>().clockOut(
                    params: AttendanceParams(
                      description: _descriptionC.text.isEmpty
                          ? ''
                          : _descriptionC.text,
                      latitude: _currentPosition!.latitude,
                      longitude: _currentPosition!.longitude,
                      location: isInRange ? 'office' : 'out-office',
                    ),
                  )
                : context.read<DoAttendanceCubit>().clockIn(
                    params: AttendanceParams(
                      description: _descriptionC.text.isEmpty
                          ? ''
                          : _descriptionC.text,
                      latitude: _currentPosition!.latitude,
                      longitude: _currentPosition!.longitude,
                      location: isInRange ? 'office' : 'out-office',
                    ),
                  ),
          );
        },
      );

  PrimaryButton actionButtonWidget({
    required String title,
    required void Function()? onPressed,
    required bool isLoading,
  }) {
    return PrimaryButton(
      isLoading: isLoading,
      onPressed: onPressed,
      title: title,
    );
  }

  Widget mapConsumer() {
    return BlocConsumer<GetCurrentPositionCubit, GetCurrentPositionState>(
      listener: (context, state) {
        if (state is GetCurrentPositionIsMocked) {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (_) => ErrorDialog(
              isDismissable: false,
              message: state.message,
              onBack: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const BottomNavView()),
                  (route) => false,
                );
              },
            ),
          );
        }
        if (state is GetCurrentPositionSuccess) {
          context.read<CheckRangeCubit>().checkRange(params: state.data);
        }
      },
      builder: (context, state) {
        if (state is GetCurrentPositionFailed) {
          switch (state.error.error) {
            case 'permission denied':
              return permissionDeniedWidget();
            case 'permission denied forever':
              return permissionDeniedForeverWidget();
            case 'location service disabled':
              return locationServiceDisableWidget();
          }
        }
        if (state is GetCurrentPositionSuccess) {
          _currentPosition = LatLng(state.data.latitude, state.data.longitude);
          return BlocBuilder<CheckRangeCubit, CheckRangeState>(
            builder: (context, stateAttendance) {
              if (stateAttendance is CheckRangeSuccess) {
                return Padding(
                  padding: EdgeInsets.only(bottom: isClockOutState ? 320.h : 0),
                  child: MapWidget(
                    mapController: _mapController,
                    currentPosition: _currentPosition!,
                    radiusPosition: LatLng(
                      double.parse(stateAttendance.data.cabangLat),
                      double.parse(stateAttendance.data.cabangLang),
                    ),
                  ),
                );
              }

              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.sizeOf(context).height * 0.5,
                ),
                child: const LocatingLoadingWidget(),
              );
            },
          );
        }
        if (state is GetCurrentPositionIsMocked) {
          return const SizedBox();
        }
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.sizeOf(context).height * 0.5,
          ),
          child: const LocatingLoadingWidget(),
        );
      },
    );
  }

  Widget permissionDeniedForeverWidget() => LocationServicesWidget(
    label:
        'Izin Lokasi telah ditolak secara permanen. Aplikasi memerlukan akses lokasi untuk layanan yang sesuai',
    btnLabel: 'BUKA PENGATURAN APLIKASI',
    onPressed: () {
      Geolocator.openAppSettings();
    },
  );

  Widget permissionDeniedWidget() => LocationServicesWidget(
    label: 'Izin Lokasi telah ditolak',
    btnLabel: 'IZINKAN',
    onPressed: () async {
      await Geolocator.requestPermission();
      if (mounted) {
        context.read<GetCurrentPositionCubit>().onGetCurrentLocation();
      }
    },
  );

  Widget locationServiceDisableWidget() => LocationServicesWidget(
    label: 'Layanan lokasi dinonaktifkan',
    btnLabel: 'AKTIFKAN LOKASI',
    onPressed: () {
      Geolocator.openLocationSettings();
    },
  );

  Widget clockWidget() {
    return Container(
      width: 197.w,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: kBorderRadius,
        boxShadow: [kBoxShadow],
      ),
      child: const Center(child: ClockWidget()),
    );
  }
}
