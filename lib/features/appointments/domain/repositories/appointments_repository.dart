// lib/features/appointments/domain/repositories/appointments_repository.dart
import '../entities/appointment.dart';

abstract class AppointmentsRepository {
  Future<List<Appointment>> fetchUpcoming();
  Future<void> create(Appointment appt);
  Future<void> delete(String id);
}
