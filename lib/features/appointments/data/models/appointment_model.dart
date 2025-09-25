// lib/features/appointments/data/models/appointment_model.dart
import '../../domain/entities/appointment.dart';

class AppointmentModel extends Appointment {
  AppointmentModel({
    required super.id,
    required super.title,
    required super.startAt,
    required super.provider,
    super.location,
    super.notes,
    super.isConfirmed = true,
  });

  factory AppointmentModel.fromMap(Map<String, dynamic> map) {
    return AppointmentModel(
      id: map['id'] as String,
      title: map['title'] as String,
      startAt: DateTime.parse(map['start_at'] as String),
      provider: map['provider'] as String,
      location: map['location'] as String?,
      notes: map['notes'] as String?,
      isConfirmed: (map['is_confirmed'] as bool?) ?? true,
    );
  }

  Map<String, dynamic> toMap(String userId) => {
        'id': id,
        'user_id': userId,
        'title': title,
        'start_at': startAt.toIso8601String(),
        'provider': provider,
        'location': location,
        'notes': notes,
        'is_confirmed': isConfirmed,
      };
}
