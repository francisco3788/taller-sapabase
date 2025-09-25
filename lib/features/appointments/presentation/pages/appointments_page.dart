// lib/features/appointments/presentation/pages/appointments_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../domain/repositories/appointments_repository.dart';
import '../../data/repositories/appointments_repository_impl.dart';
import '../../data/datasources/appointments_remote_ds.dart';
import '../controllers/appointments_controller.dart';
import '../widgets/appointment_card.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});
  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  late final AppointmentsController c;

  @override
  void initState() {
    super.initState();
    final repo = AppointmentsRepositoryImpl(remote: AppointmentsRemoteDS());
    c = Get.put(AppointmentsController(repo));
    c.load();
  }

  @override
  Widget build(BuildContext context) {
    final nowTxt = DateFormat('EEEE, d \'de\' MMMM y', 'es').format(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: Text('Citas • $nowTxt', style: Theme.of(context).textTheme.titleMedium),
      ),
      body: Obx(() {
        if (c.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (c.items.isEmpty) {
          return const Center(child: Text('Sin citas próximas'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: c.items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) => AppointmentCard(appt: c.items[i], onDelete: () => c.remove(c.items[i].id)),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/new')!.then((_) => c.load()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
