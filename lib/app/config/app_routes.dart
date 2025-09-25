import 'package:get/get.dart';
import '../../features/appointments/presentation/pages/appointments_page.dart';
import '../../features/appointments/presentation/pages/new_appointment_page.dart';

class AppRoutes {
  static const appointments = '/';
  static const newAppointment = '/new';

  static final pages = <GetPage>[
    GetPage(name: appointments, page: () => const AppointmentsPage()),
    GetPage(name: newAppointment, page: () => const NewAppointmentPage()),
  ];
}
