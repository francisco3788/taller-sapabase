// lib/features/appointments/presentation/widgets/appointment_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/appointment.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appt;
  final VoidCallback? onDelete;
  const AppointmentCard({super.key, required this.appt, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final dateTxt = DateFormat('EEE d MMM, HH:mm', 'es').format(appt.startAt);
    return Card(
      child: ListTile(
        title: Text(appt.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('$dateTxt · ${appt.provider}${appt.location != null ? " · ${appt.location}" : ""}'),
        trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: onDelete),
      ),
    );
  }
}
