// lib/features/appointments/presentation/controllers/appointments_controller.dart
import 'package:get/get.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointments_repository.dart';

class AppointmentsController extends GetxController {
  final AppointmentsRepository repo;

  AppointmentsController(this.repo);

  final RxBool loading = false.obs;
  final RxList<Appointment> items = <Appointment>[].obs;

  Future<void> load() async {
    loading.value = true;
    try {
      items.assignAll(await repo.fetchUpcoming());
    } finally {
      loading.value = false;
    }
  }

  Future<void> add(Appointment a) async {
    await repo.create(a);
    await load();
  }

  Future<void> remove(String id) async {
    await repo.delete(id);
    items.removeWhere((e) => e.id == id);
  }
}
