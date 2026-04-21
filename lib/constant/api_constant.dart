class ApiConstants {
  // Pass with: flutter run --dart-define=API_BASE_URL=https://your-api.com
  static const String apiBaseUrl = "https://hr.balajiblossomsstore.com/api/hris";
  
  // String.fromEnvironment(
  //   'API_BASE_URL',
  //   defaultValue: 'https://your-api.example.com',
  // );

  // Auth
  static String get loginUrl       => '$apiBaseUrl/auth/login';
  static String get generateOtpUrl => '$apiBaseUrl/auth/generate-otp';
  static String get validateOtpUrl => '$apiBaseUrl/auth/validate-otp';

  // HR
  static String get addSupervisorUrl            => '$apiBaseUrl/hr/create/supervisor';
  static String get getSupervisorsByStatusUrl   => '$apiBaseUrl/hr/find/supervisorByStatus';
  static String get getEmployeesBySupervisorUrl => '$apiBaseUrl/hr/find/employeesBySupervisor';
  static String get transferEmployeesUrl        => '$apiBaseUrl/hr/employee/transfer';
  static String get viewTimesheetStatusUrl      => '$apiBaseUrl/hr/view/timesheetsByStatus';
  static String get viewTimesheetUrl            => '$apiBaseUrl/hr/view/timesheetById';
  static String get updateTimesheetStatusUrl    => '$apiBaseUrl/hr/update/timesheetStatus';
  static String get viewManagerPayrollUrl       => '$apiBaseUrl/hr/view/manager/payroll';
  static String get markPayrollPaidUrl          => '$apiBaseUrl/hr/payroll/mark/paid';
  static String get createEmployeeUrl           => '$apiBaseUrl/hr/create/employee';
  static String get addExtraPaymentUrl          => '$apiBaseUrl/hr/add/extraPayment';
  static String get updateExtraPaymentUrl       => '$apiBaseUrl/hr/update/extraPayment';
  static String get deleteExtraPaymentUrl       => '$apiBaseUrl/hr/delete/extraPayment';

  // Manager
  static String get viewTimesheetsManagerUrl => '$apiBaseUrl/manager/view/timesheets';
  static String get submitTimesheetsUrl      => '$apiBaseUrl/manager/submit/timesheet';

  // Info / Common
  static String get extraCategoriesUrl => '$apiBaseUrl/info/extra-categories';
  static String get findManagerListUrl => '$apiBaseUrl/info/findManagerList';
  static String get getLocationUrl     => '$apiBaseUrl/info/work-locations';
  static String get getPayrollWeekUrl  => '$apiBaseUrl/info/getPayrollWeek';
}