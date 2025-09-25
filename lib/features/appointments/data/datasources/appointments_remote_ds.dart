// lib/features/appointments/data/datasources/appointments_remote_ds.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../app/supabase_client.dart';

class AppointmentsRemoteDS {
  final SupabaseClient _c = sclient;

  Future<List<Map<String, dynamic>>> fetchUpcomingRaw(String userId) async {
    final res = await _c
        .from('appointments')
        .select()
        .eq('user_id', userId)
        .gte('start_at', DateTime.now().toIso8601String())
        .order('start_at')
        .limit(50);
    return List<Map<String, dynamic>>.from(res);
  }

  Future<void> insert(Map<String, dynamic> data) async {
    await _c.from('appointments').insert(data);
  }

  Future<void> delete(String id, String userId) async {
    await _c.from('appointments').delete().eq('id', id).eq('user_id', userId);
  }
}
