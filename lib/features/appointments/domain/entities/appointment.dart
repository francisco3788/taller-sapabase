// lib/features/appointments/domain/entities/appointment.dart
class Appointment {
  final String id;
  final String title;
  final DateTime startAt;
  final String provider; // doctor/medico
  final String? location;
  final String? notes;
  final bool isConfirmed;

  Appointment({
    required this.id,
    required this.title,
    required this.startAt,
    required this.provider,
    this.location,
    this.notes,
    this.isConfirmed = true,
  });
}
