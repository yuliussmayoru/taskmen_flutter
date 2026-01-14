import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/check_visit_cubit/check_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/view/checkin_visit_view.dart';
import 'package:taskmen/features/checkin_visit/presentation/view/checkout_visit_form_view.dart';
import 'package:taskmen/features/list_of_visit/presentation/view/list_of_visit_view.dart';
import 'package:taskmen/features/location/bloc/get_current_position_cubit/get_current_position_cubit.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../app/widgets/custom_dialog_widget.dart';
import '../../../attendance/presentation/widgets/location_services_widget.dart';
import '../../../bottom_navigation/presentation/view/bottom_nav_view.dart';

class VisitWrapperView extends StatelessWidget {
  const VisitWrapperView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<CheckVisitCubit>()),
        BlocProvider(
          create: (context) =>
              sl<GetCurrentPositionCubit>()..onGetCurrentLocation(),
        ),
      ],
      child: const VisitWrapperPage(),
    );
  }
}

class VisitWrapperPage extends StatefulWidget {
  const VisitWrapperPage({super.key});

  @override
  State<VisitWrapperPage> createState() => _VisitWrapperPageState();
}

class _VisitWrapperPageState extends State<VisitWrapperPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<GetCurrentPositionCubit, GetCurrentPositionState>(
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
            context.read<CheckVisitCubit>().checkVisit(
              lat: state.data.latitude,
              lon: state.data.longitude,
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
          if (state is GetCurrentPositionIsMocked) {
            return const SizedBox();
          }
          if (state is GetCurrentPositionSuccess) {
            return checkVisitBuilder();
          }
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const LoadingWidget(),
              SizedBox(height: 16.h),
              const Text('Mohon tunggu...'),
            ],
          );
        },
      ),
    );
  }

  Widget checkVisitBuilder() => BlocBuilder<CheckVisitCubit, CheckVisitState>(
    builder: (context, state) {
      if (state is CheckVisitFailed) {
        return Center(child: Text(state.error.message));
      }
      if (state is CheckVisitSuccess) {
        return state.data == null
            ? const ListOfVisitView()
            : state.data?.posisi == 'update-kunjungan'
            ? CheckOutVisitFormView(id: state.data!.visit.assignmentId)
            : const CheckinVisitView();
      }
      return const LoadingWidget();
    },
  );

  Widget permissionDeniedForeverWidget() => LocationServicesWidget(
    label:
        'Izin Lokasi telah ditolak secara permanen. Aplikasi memerlukan akses lokasi untuk layanan yang sesuai',
    btnLabel: 'BUKA PENGATURAN APLIKASI',
    onPressed: () async {
      await Geolocator.openAppSettings();
      if (mounted) {
        context.read<GetCurrentPositionCubit>().onGetCurrentLocation();
      }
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
    onPressed: () async {
      await Geolocator.openLocationSettings();
      if (mounted) {
        context.read<GetCurrentPositionCubit>().onGetCurrentLocation();
      }
    },
  );
}
