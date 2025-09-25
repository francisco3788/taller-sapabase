// lib/features/appointments/presentation/pages/new_appointment_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/appointment.dart';
import '../controllers/appointments_controller.dart';

class NewAppointmentPage extends StatefulWidget {
  const NewAppointmentPage({super.key});
  @override
  State<NewAppointmentPage> createState() => _NewAppointmentPageState();
}

class _NewAppointmentPageState extends State<NewAppointmentPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _provider = TextEditingController();
  final _location = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _start;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppointmentsController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva cita')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _title, decoration: const InputDecoration(labelText: 'Título'), validator: (v)=> v!.isEmpty?'Requerido':null),
              const SizedBox(height: 12),
              TextFormField(controller: _provider, decoration: const InputDecoration(labelText: 'Profesional/Servicio'), validator: (v)=> v!.isEmpty?'Requerido':null),
              const SizedBox(height: 12),
              TextFormField(controller: _location, decoration: const InputDecoration(labelText: 'Lugar (opcional)')),
              const SizedBox(height: 12),
              TextFormField(controller: _notes, decoration: const InputDecoration(labelText: 'Notas (opcional)')),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () async {
                  final now = DateTime.now();
                  final d = await showDatePicker(context: context, initialDate: now, firstDate: now, lastDate: DateTime(now.year+2), locale: const Locale('es'));
                  if (d == null) return;
                  final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                  if (t == null) return;
                  setState(()=> _start = DateTime(d.year, d.month, d.day, t.hour, t.minute));
                },
                child: Text(_start == null ? 'Seleccionar fecha y hora' : _start.toString()),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () async {
                  if (!(_formKey.currentState?.validate() ?? false) || _start == null) return;
                  final a = Appointment(
                    id: const Uuid().v4(),
                    title: _title.text.trim(),
                    startAt: _start!,
                    provider: _provider.text.trim(),
                    location: _location.text.trim().isEmpty ? null : _location.text.trim(),
                    notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
                  );
                  await c.add(a);
                  if (mounted) Get.back();
                },
                child: const Text('Guardar cita'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
