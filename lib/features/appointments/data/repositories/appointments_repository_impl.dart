// lib/features/appointments/data/repositories/appointments_repository_impl.dart
import 'package:citas_salud/app/supabase_client.dart'; // ✅ UID seguro
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointments_repository.dart';
import '../datasources/appointments_remote_ds.dart';
import '../models/appointment_model.dart';

class AppointmentsRepositoryImpl implements AppointmentsRepository {
  final AppointmentsRemoteDS remote;

  AppointmentsRepositoryImpl({required this.remote});

  // ✅ Lanza StateError si no hay sesión (evita null! crash)
  String _requireUid() => getCurrentUidOrThrow();

  @override
  Future<List<Appointment>> fetchUpcoming() async {
    final uid = _requireUid();
    final rows = await remote.fetchUpcomingRaw(uid);
    return rows
        .map<Appointment>((m) => AppointmentModel.fromMap(m))
        .toList();
  }

  @override
  Future<void> create(Appointment appt) async {
    final uid = _requireUid();
    final model = AppointmentModel(
      id: appt.id,
      title: appt.title,
      startAt: appt.startAt,
      provider: appt.provider,
      location: appt.location,
      notes: appt.notes,
      isConfirmed: appt.isConfirmed,
    );
    await remote.insert(model.toMap(uid));
  }

  @override
  Future<void> delete(String id) async {
    final uid = _requireUid();
    await remote.delete(id, uid);
  }
}
