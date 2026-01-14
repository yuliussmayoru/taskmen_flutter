import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/app/widgets/primary_button.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/core/utils/animated_route.dart';
import 'package:taskmen/features/attendance/presentation/widgets/location_services_widget.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_in_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_checkin_range_usecase.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/check_visit_cubit/check_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/do_visit_cubit/do_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_check_in_range_cubit/get_check_in_range_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/view/checkout_visit_form_view.dart';
import 'package:taskmen/features/checkin_visit/presentation/widgets/clock_widget.dart';
import 'package:taskmen/features/location/bloc/get_current_position_cubit/get_current_position_cubit.dart';

import '../../../../app/widgets/custom_dialog_widget.dart';
import '../../../../app/widgets/custom_text_widget.dart';
import '../../../../core/utils/global_definition.dart';
import '../../../../injection_container.dart';
import '../../../attendance/presentation/widgets/map_widget.dart';
import '../../../bottom_navigation/presentation/view/bottom_nav_view.dart';
import '../bloc/create_visit_cubit/create_visit_cubit.dart';

class CheckinVisitView extends StatelessWidget {
  final dynamic visitId;
  const CheckinVisitView({super.key, this.visitId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              sl<GetCurrentPositionCubit>()..onGetCurrentLocation(),
        ),
        BlocProvider(create: (context) => sl<CheckVisitCubit>()),
        BlocProvider(create: (context) => sl<GetCheckInRangeCubit>()),
        BlocProvider(create: (context) => sl<DoVisitCubit>()),
        BlocProvider(create: (context) => sl<CreateVisitCubit>()),
      ],
      child: CheckinVisitPage(visitId: visitId),
    );
  }
}

class CheckinVisitPage extends StatefulWidget {
  final dynamic visitId;
  const CheckinVisitPage({super.key, this.visitId});

  @override
  State<CheckinVisitPage> createState() => _CheckinVisitPageState();
}

class _CheckinVisitPageState extends State<CheckinVisitPage>
    with SingleTickerProviderStateMixin {
  final _mapController = MapController();
  LatLng? _currentPosition;
  bool isCheckOutState = false;
  bool isInRange = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isCheckOutState,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (isCheckOutState) {
          showDialog(
            context: context,
            builder: (_) => ConfirmDialog(
              message: 'Yakin ingin keluar?',
              onTapConfirm: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const BottomNavView()),
                  (route) => false,
                );
              },
              titleConfirmBtn: 'Ya',
            ),
          );
        }
      },
      child: Scaffold(
        appBar: customAppBar(
          title: 'Kunjungan',
          actionIcons: [
            IconButton(
              onPressed: () => context
                  .read<GetCurrentPositionCubit>()
                  .onGetCurrentLocation(),
              icon: const Icon(Icons.my_location),
            ),
          ],
        ),
        body: Stack(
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
                      top: 40.h,
                      left: 24.w,
                      right: 24.w,
                      bottom: 40.h,
                    ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: kWhite,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.r),
                        topRight: Radius.circular(10.r),
                      ),
                    ),
                    child: checkVisitConsumer(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget checkVisitConsumer() {
    return BlocConsumer<CheckVisitCubit, CheckVisitState>(
      listener: (context, state) async {
        if (state is CheckVisitSuccess) {
          context.read<GetCheckInRangeCubit>().getCheckInRange(
            params: CheckInRangeParams(
              id: widget.visitId,
              lat: _currentPosition!.latitude,
              lon: _currentPosition!.longitude,
            ),
          );
        }
      },
      builder: (context, state) {
        switch (state) {
          case CheckVisitSuccess():
            {
              if (state.data != null) {
                final data = state.data;
                isInRange = data!.range!.contains('in');
                if (data.visit.inLat != null) {
                  isCheckOutState = true;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...recordedCheckinWidget(data.visit),
                      SizedBox(height: 24.h),
                      checkAndOutConsumer(data.visit),
                      SizedBox(height: 8.h),
                      rangeIndicatorWidget(isInRange),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      checkAndOutConsumer(data.visit),
                      SizedBox(height: 8.h),
                      rangeIndicatorWidget(isInRange),
                    ],
                  );
                }
              } else {
                return getRangeCheckInConsumer();
              }
            }
          default:
            CheckVisitInitial();
        }
        return const LoadingWidget();
      },
    );
  }

  Widget getRangeCheckInConsumer() {
    return BlocBuilder<GetCheckInRangeCubit, GetCheckInRangeState>(
      builder: (context, state) {
        switch (state) {
          case GetCheckInRangeSuccess():
            {
              final data = state.data;
              isInRange = data!.range!.contains('in');
              return Column(
                children: [
                  checkAndOutConsumer(data.visit),
                  SizedBox(height: 8.h),
                  rangeIndicatorWidget(isInRange),
                ],
              );
            }
          case GetCheckInRangeFailed():
            {
              return CustomTextWidget(text: state.error.message);
            }
          default:
            GetCheckInRangeInitial;
        }
        return const LoadingWidget();
      },
    );
  }

  List<Widget> recordedCheckinWidget(VisitDatumEntity data) {
    return [
      const CustomTextWidget(
        text: 'Check In',
        size: 20,
        weight: FontWeight.w600,
      ),
      CustomTextWidget(
        text:
            'Recorded ${DateFormat('HH:mm').format(data.createdAt.toLocal())}',
        size: 20,
        weight: FontWeight.w600,
      ),
    ];
  }

  Widget rangeIndicatorWidget(bool isInRange) => Row(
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
  );

  Widget createVisitListener() {
    return BlocListener<CreateVisitCubit, CreateVisitState>(
      listener: (context, state) {
        if (state is CreateVisitSuccess) {}
        if (state is CreateVisitFailed) {}
      },
      child: null,
    );
  }

  Widget checkAndOutConsumer(VisitDatumEntity data) =>
      BlocConsumer<DoVisitCubit, DoVisitState>(
        listener: (context, state) {
          switch (state) {
            case CheckInSuccess():
              {
                context.read<CreateVisitCubit>().createVisit(
                  id: state.data!.id,
                );
                showDialog(
                  context: context,
                  builder: (_) => SuccessDialog(
                    message: 'Success',
                    onPressed: () => Navigator.pop(context),
                  ),
                ).then((value) {
                  if (context.mounted) {
                    context.read<CheckVisitCubit>().checkVisit(
                      lat: _currentPosition!.latitude,
                      lon: _currentPosition!.longitude,
                    );
                  }
                });
                createVisitListener();
              }
            case CheckOutSuccess():
              {
                Navigator.push(
                  context,
                  animateRoute(
                    child: CheckOutVisitFormView(id: state.data!.assignmentId),
                  ),
                );
              }
            case CheckInFailed():
              {
                showDialog(
                  context: context,
                  builder: (_) => ErrorDialog(message: state.error.message),
                );
              }
            case CheckOutFailed():
              {
                showDialog(
                  context: context,
                  builder: (_) => ErrorDialog(message: state.error.message),
                );
              }
            default:
              DoVisitInitial();
          }
        },
        builder: (context, state) {
          return actionButtonWidget(
            isLoading: state is CheckInLoading || state is CheckOutLoading,
            title: isCheckOutState ? 'Check Out' : 'Check In',
            onPressed: () => isCheckOutState
                ? context.read<DoVisitCubit>().checkOut(
                    params: VisitParams(
                      type: 'out',
                      id: data.id,
                      lat: _currentPosition!.latitude,
                      lon: _currentPosition!.longitude,
                      location: isInRange ? 'in' : 'out',
                    ),
                  )
                : context.read<DoVisitCubit>().checkIn(
                    params: VisitParams(
                      id: data.id,
                      lat: _currentPosition!.latitude,
                      lon: _currentPosition!.longitude,
                      location: isInRange ? 'in' : 'out',
                    ),
                  ),
          );
        },
      );

  Widget actionButtonWidget({
    required String title,
    required void Function()? onPressed,
    required bool isLoading,
  }) {
    return SizedBox(
      width: double.infinity,
      child: PrimaryButton(
        isDisable: !isInRange,
        isLoading: isLoading,
        onPressed: onPressed,
        title: title,
      ),
    );
  }

  Widget mapConsumer() {
    return BlocConsumer<GetCurrentPositionCubit, GetCurrentPositionState>(
      listener: (context, state) {
        if (state is GetCurrentPositionSuccess) {
          context.read<CheckVisitCubit>().checkVisit(
            lat: state.data.latitude,
            lon: state.data.longitude,
          );
        }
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
          return BlocBuilder<GetCheckInRangeCubit, GetCheckInRangeState>(
            builder: (context, stateVisit) {
              if (stateVisit is GetCheckInRangeSuccess) {
                return MapWidget(
                  mapController: _mapController,
                  currentPosition: _currentPosition!,
                  radiusPosition: LatLng(
                    double.parse(stateVisit.data?.customer?.lat ?? '0'),
                    double.parse(stateVisit.data?.customer?.lang ?? '0'),
                  ),
                );
              }

              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.sizeOf(context).height * 0.5,
                ),
                child: const LoadingWidget(),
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
          child: const LoadingWidget(),
        );
      },
    );
  }

  Widget permissionDeniedForeverWidget() => LocationServicesWidget(
    label:
        'Location Permission are permanently denied.This app need a permission to access your location',
    btnLabel: 'OPEN APP SETTINGS',
    onPressed: () {
      Geolocator.openAppSettings();
    },
  );

  Widget permissionDeniedWidget() => LocationServicesWidget(
    label: 'Location Permission are denied',
    btnLabel: 'ENABLE PERMISSION',
    onPressed: () async {
      await Geolocator.requestPermission();
      if (mounted) {
        context.read<GetCurrentPositionCubit>().onGetCurrentLocation();
      }
    },
  );

  Widget locationServiceDisableWidget() => LocationServicesWidget(
    label: 'Location services are disabled',
    btnLabel: 'ENABLE LOCATION',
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
