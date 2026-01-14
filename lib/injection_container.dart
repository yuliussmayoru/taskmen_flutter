import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/utils/dio.dart';
import 'package:taskmen/core/utils/helpers.dart';
import 'package:taskmen/features/assignments/data/repositories/assignment_repository_impl.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_assignment_by_id_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_assignments_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_dashboard_assignments_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_type_assignment_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/update_assignment_usecase.dart';
import 'package:taskmen/features/assignments/presentation/bloc/create_assignment_cubit/create_assignment_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_assignment_by_id_cubit/get_assignment_by_id_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_assignment_cubit/get_assignments_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_dashboard_assignments_cubit/get_dashboard_assignments_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_type_assignment_cubit/get_type_assignment_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/update_assignment_cubit/update_assignment_cubit.dart';
import 'package:taskmen/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:taskmen/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:taskmen/features/attendance/domain/usecase/check_attendance_usecase.dart';
import 'package:taskmen/features/attendance/domain/usecase/check_range_usecase.dart';
import 'package:taskmen/features/attendance/domain/usecase/do_attendance_usecase.dart';
import 'package:taskmen/features/attendance/presentation/bloc/chech_attendance_cubit/check_attendance_cubit.dart';
import 'package:taskmen/features/attendance/presentation/bloc/check_range_cubit/check_range_cubit.dart';
import 'package:taskmen/features/attendance/presentation/bloc/do_attendance_cubit/do_attendance_cubit.dart';
import 'package:taskmen/features/auth/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:taskmen/features/checkin_visit/data/repositories/visit_repository_impl.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_in_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_visit_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/create_visit_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_checkin_range_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_visit_by_id_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_visits_usecase.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/check_visit_cubit/check_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/create_visit_cubit/create_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/do_visit_cubit/do_visit_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_check_in_range_cubit/get_check_in_range_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_visit_by_id_cubit/get_visit_by_id_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_visits_cubit/get_visits_cubit.dart';
import 'package:taskmen/features/create_assignment/data/repositories/customer_repository_impl.dart';
import 'package:taskmen/features/create_assignment/data/repositories/products_repository_impl.dart';
import 'package:taskmen/features/create_assignment/domain/repositories/customer_repository.dart';
import 'package:taskmen/features/create_assignment/domain/repositories/products_repository.dart';
import 'package:taskmen/features/create_assignment/domain/usecase/get_customers_usecase.dart';
import 'package:taskmen/features/create_assignment/domain/usecase/get_products_usecase.dart';
import 'package:taskmen/features/create_assignment/presentation/bloc/get_customer_cubit/get_customer_cubit.dart';
import 'package:taskmen/features/create_assignment/presentation/bloc/get_products_cubit/get_products_cubit.dart';
import 'package:taskmen/features/create_planning/data/repositories/sales_repository_impl.dart';
import 'package:taskmen/features/create_planning/domain/repositories/sales_repository.dart';
import 'package:taskmen/features/create_planning/domain/usecase/get_sales_usecase.dart';
import 'package:taskmen/features/create_planning/presentation/bloc/get_sales_cubit/get_sales_cubit.dart';
import 'package:taskmen/features/home/data/repositories/dashboard_repository_impl.dart';
import 'package:taskmen/features/home/domain/repositories/dashboard_repository.dart';
import 'package:taskmen/features/home/domain/usecase/get_product_focus_usecase.dart';
import 'package:taskmen/features/home/domain/usecase/get_total_assignment_usecase.dart';
import 'package:taskmen/features/home/presentation/bloc/get_product_focus_cubit/get_product_focus_cubit.dart';
import 'package:taskmen/features/home/presentation/bloc/get_total_assignment_cubit/get_total_assignment_cubit.dart';
import 'package:taskmen/features/location/bloc/get_current_position_cubit/get_current_position_cubit.dart';
import 'package:taskmen/features/login/data/repositories/auth_repository_impl.dart';
import 'package:taskmen/features/login/domain/repositories/auth_repository.dart';
import 'package:taskmen/features/login/domain/usecase/login_usecase.dart';
import 'package:taskmen/features/login/presentation/bloc/login_cubit/login_cubit.dart';
import 'package:taskmen/features/planning/data/repositories/planning_repository_impl.dart';
import 'package:taskmen/features/planning/domain/repositories/planning_repository.dart';
import 'package:taskmen/features/planning/domain/usecase/create_planning_usecase.dart';
import 'package:taskmen/features/planning/domain/usecase/get_plannings_usecase.dart';
import 'package:taskmen/features/planning/presentation/bloc/create_planning_cubit/create_planning_cubit.dart';
import 'package:taskmen/features/planning/presentation/bloc/get_plannings_cubit/get_plannings_cubit.dart';
import 'package:taskmen/features/report/data/repositories/report_repository_impl.dart';
import 'package:taskmen/features/report/domain/repositories/report_repository.dart';
import 'package:taskmen/features/report/domain/usecase/get_attendance_report_usecase.dart';
import 'package:taskmen/features/report/domain/usecase/get_visit_report_usecase.dart';
import 'package:taskmen/features/report/presentation/bloc/get_attendance_report_cubit/get_attendance_report_cubit.dart';
import 'package:taskmen/features/report/presentation/bloc/get_visit_report_cubit/get_visit_report_cubit.dart';
import 'core/platform/network_info.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// location
  sl.registerFactory(() => GetCurrentPositionCubit());

  /// Attendance
  sl.registerFactory(() => DoAttendanceCubit(useCase: sl()));
  sl.registerFactory(() => CheckRangeCubit(useCase: sl()));
  sl.registerFactory(() => CheckAttendanceCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => DoAttendanceUseCase(repo: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton(
    () => CheckAttendanceUseCase(repo: sl(), networkInfo: sl()),
  );
  sl.registerFactory(() => CheckRangeUseCase(repo: sl(), networkInfo: sl()));
  // repo
  sl.registerFactory<AttendanceRepository>(() => AttendanceRepositoryImpl());

  /// auth
  sl.registerFactory(() => LoginCubit(useCase: sl()));
  sl.registerFactory(() => AuthCubit(prefs: sl()));
  // usecase
  sl.registerLazySingleton(() => LoginUseCase(networkInfo: sl(), repo: sl()));
  // repository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());

  /// Planning
  sl.registerFactory(() => GetPlanningsCubit(useCase: sl()));
  sl.registerFactory(() => CreatePlanningCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetPlanningsUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => CreatePlanningUseCase(repo: sl(), networkInfo: sl()),
  );
  // repo
  sl.registerLazySingleton<PlanningRepository>(() => PlanningRepositoryImpl());

  /// Sales
  sl.registerFactory(() => GetSalesCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetSalesUseCase(repo: sl(), networkInfo: sl()),
  );
  // repo
  sl.registerLazySingleton<SalesRepository>(() => SalesRepositoryImpl());

  /// Customer
  sl.registerFactory(() => GetCustomerCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetCustomersUseCase(networkInfo: sl(), repo: sl()),
  );
  // repo
  sl.registerLazySingleton<CustomerRepository>(() => CustomerRepositoryImpl());

  /// Assignments
  sl.registerFactory(() => GetAssignmentsCubit(useCase: sl()));
  sl.registerFactory(() => GetTypeAssignmentCubit(useCase: sl()));
  sl.registerFactory(() => CreateAssignmentCubit(useCase: sl()));
  sl.registerFactory(() => UpdateAssignmentCubit(useCase: sl()));
  sl.registerFactory(() => GetAssignmentByIdCubit(useCase: sl()));
  sl.registerFactory(() => GetDashboardAssignmentsCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetDashboardAssignmentsUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => GetAssignmentsUseCase(repo: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton(
    () => CreateAssignmentUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => GetTypeAssignmentUseCase(repo: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton(
    () => UpdateAssignmentUseCase(repo: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton(
    () => GetAssignmentByIdUseCase(networkInfo: sl(), repo: sl()),
  );
  // repo
  sl.registerLazySingleton<AssignmentRepository>(
    () => AssignmentRepositoryImpl(),
  );

  /// Products
  sl.registerFactory(() => GetProductsCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetProductsUseCase(repo: sl(), networkInfo: sl()),
  );
  // repo
  sl.registerLazySingleton<ProductsRepository>(() => ProductsRepositoryImpl());

  /// Visit
  sl.registerFactory(() => GetVisitsCubit(useCase: sl()));
  sl.registerFactory(() => GetVisitByIdCubit(useCase: sl()));
  sl.registerFactory(() => CheckVisitCubit(useCase: sl()));
  sl.registerFactory(() => DoVisitCubit(useCase: sl()));
  sl.registerFactory(() => CreateVisitCubit(useCase: sl()));
  sl.registerFactory(() => GetCheckInRangeCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetVisitsUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => GetVisitByIdUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => CreateVisitUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => CheckVisitUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(() => DoVisitUseCase(repo: sl(), networkInfo: sl()));
  sl.registerLazySingleton(
    () => GetCheckInRangeUseCase(repo: sl(), networkInfo: sl()),
  );
  // repo
  sl.registerLazySingleton<VisitRepository>(() => VisitRepositoryImpl());

  /// DASHBOARD
  sl.registerFactory(() => GetTotalAssignmentCubit(useCase: sl()));
  sl.registerFactory(() => GetProductFocusCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetTotalAssignmentUseCase(networkInfo: sl(), repo: sl()),
  );
  sl.registerLazySingleton(
    () => GetProductFocusUseCase(networkInfo: sl(), repo: sl()),
  );
  // repository
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(),
  );

  // REPORT
  sl.registerFactory(() => GetAttendanceReportCubit(useCase: sl()));
  sl.registerFactory(() => GetVisitReportCubit(useCase: sl()));
  // usecase
  sl.registerLazySingleton(
    () => GetAttendanceReportUseCase(repo: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton(
    () => GetVisitReportUseCase(repo: sl(), networkInfo: sl()),
  );
  // repository
  sl.registerLazySingleton<ReportRepository>(() => ReportRepositoryImpl());

  /// !external
  final prefs = await SharedPreferences.getInstance();
  final dio = DioHelper().dio;

  sl.registerLazySingleton(() => InternetConnectionChecker.instance);
  sl.registerLazySingleton(() => prefs);
  sl.registerFactory<Dio>(() => dio);

  /// core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerFactory(() => Debouncer());
}
