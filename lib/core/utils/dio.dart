import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/app/widgets/custom_dialog_widget.dart';
import 'package:taskmen/core/utils/env_config.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/login/presentation/view/login_view.dart';
import 'package:taskmen/injection_container.dart';

class DioHelper {
  Dio dio = init();

  static Dio init() {
    var dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(minutes: 60),
        followRedirects: false,
      ),
    );
    final interceptors = InterceptorsWrapper(onRequest: (options, handler) {
      return handler.next(options);
    }, onResponse: (response, handler) async {
      log('<== ${response.statusCode} : ${response.data} ==>',
          name: 'RESPONSE');
      return handler.next(response);
    }, onError: (DioException e, handler) async {
      if (e.response?.statusCode == 401) {
        final prefs = sl<SharedPreferences>();
        showDialog(
          barrierDismissible: false,
          context: navigatorKey.currentContext!,
          builder: (_) => ErrorDialog(
              onBack: () {
                Navigator.pushAndRemoveUntil(
                    navigatorKey.currentContext!,
                    MaterialPageRoute(builder: (_) => const LoginView()),
                    (route) => false);
              },
              message: 'Sesi telah habis\nSilakan login kembali'),
        );
        prefs.clear();
      }
      log(
          e.response?.data != null
              ? '<== ${e.message} || ${e.response?.data} ==>'
              : '<== ${e.message} || Unknown error ==>',
          name: 'DIO ERROR');
      return handler.next(e);
    });

    dio.interceptors.add(interceptors);

    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 100,
      ),
    );

    return dio;
  }
}
