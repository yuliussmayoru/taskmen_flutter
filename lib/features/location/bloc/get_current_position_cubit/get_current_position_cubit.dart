import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/location/data/entities/location.dart';

part 'get_current_position_state.dart';

class GetCurrentPositionCubit extends Cubit<GetCurrentPositionState> {
  GetCurrentPositionCubit() : super(GetCurrentPositionInitial());

  Future<void> onGetCurrentLocation() async {
    emit(GetCurrentPositionLoading());
    bool serviceEnabled;
    LocationPermission permission;
    try {
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        log('Location services are disabled.');
        emit(
          const GetCurrentPositionFailed(
            error: ErrorModel(error: 'location service disabled'),
          ),
        );
      }
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          log('permission denied');
          emit(
            const GetCurrentPositionFailed(
              error: ErrorModel(error: 'permission denied'),
            ),
          );
        }
      }
      if (permission == LocationPermission.deniedForever) {
        log('permission denied forever');
        emit(
          const GetCurrentPositionFailed(
            error: ErrorModel(error: 'permission denied forever'),
          ),
        );
      }
      final data = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best,
        ),
      );
      if (data.isMocked) {
        emit(
          const GetCurrentPositionIsMocked(
            message:
                'Lokasi palsu terdeteksi! Anda tidak diizinkan untuk melakukan aksi',
          ),
        );
      } else {
        emit(
          GetCurrentPositionSuccess(
            data: Location(latitude: data.latitude, longitude: data.longitude),
          ),
        );
      }
    } catch (e) {
      emit(GetCurrentPositionFailed(error: ErrorModel(error: e.toString())));
    }
  }
}
