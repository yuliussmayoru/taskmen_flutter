import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/auth/presentation/views/auth_wrapper_view.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/check_visit_cubit/check_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/view/checkout_visit_form_view.dart';
import 'package:taskmen/features/location/bloc/get_current_position_cubit/get_current_position_cubit.dart';
import 'package:taskmen/injection_container.dart';

import '../themes/color.dart';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (_, child) {
        return MaterialApp(
          title: 'Taskmen',
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          scaffoldMessengerKey: scaffoldMessengerKey,
          builder: (context, child) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(create: (context) => sl<CheckVisitCubit>()),
                BlocProvider(
                  create: (context) =>
                      sl<GetCurrentPositionCubit>()..onGetCurrentLocation(),
                ),
              ],
              child:
                  BlocListener<
                    GetCurrentPositionCubit,
                    GetCurrentPositionState
                  >(
                    listener: (context, state) async {
                      if (state is GetCurrentPositionSuccess) {
                        await context.read<CheckVisitCubit>().checkVisit(
                          lat: state.data.latitude,
                          lon: state.data.longitude,
                        );
                      }
                    },
                    child: BlocListener<CheckVisitCubit, CheckVisitState>(
                      listener: (context, state) {
                        if (state is CheckVisitSuccess) {
                          // if (false) {
                          if (state.data != null &&
                              state.data?.posisi != 'update-kunjungan') {
                            final currentlatitudeLocation =
                                (context.read<GetCurrentPositionCubit>().state
                                        as GetCurrentPositionSuccess)
                                    .data
                                    .latitude;
                            final currentlongitudeLocation =
                                (context.read<GetCurrentPositionCubit>().state
                                        as GetCurrentPositionSuccess)
                                    .data
                                    .longitude;

                            final distanceInMeters = Geolocator.distanceBetween(
                              double.parse(state.data?.visit.inLat ?? '0'),
                              double.parse(state.data?.visit.inLng ?? '0'),
                              currentlatitudeLocation,
                              currentlongitudeLocation,
                            );

                            if (distanceInMeters > 100) {
                              Navigator.push(
                                navigatorKey.currentContext!,
                                MaterialPageRoute(
                                  builder: (context) => CheckOutVisitFormView(
                                    id: state.data?.visit.assignmentId ?? 0,
                                  ),
                                ),
                              );
                            }
                          }
                        }
                      },
                      child: child,
                    ),
                  ),
            );
          },
          theme: ThemeData(
            scaffoldBackgroundColor: kBackgroundColor,
            appBarTheme: const AppBarTheme(
              backgroundColor: kWhite,
              iconTheme: IconThemeData(color: kBlack),
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarBrightness: Brightness.light,
                statusBarIconBrightness: Brightness.dark,
                statusBarColor: kWhite,
              ),
            ),
            colorScheme: ColorScheme.fromSwatch(
              primarySwatch: kPrimarySwatch,
              accentColor: kBlack,
            ),
            useMaterial3: true,
            fontFamily: 'Inter',
          ),
          home: const AuthWrapperView(),
        );
      },
    );
  }
}
