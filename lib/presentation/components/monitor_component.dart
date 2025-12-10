import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/features/monitor/monitor_provider.dart';

class MonitorComponent extends ConsumerWidget {
  const MonitorComponent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monitorAsync = ref.watch(monitorProvider);

    return monitorAsync.when(
      loading: () => const CircularProgressIndicator(),
      error: (err, _) => Text(
        "Erro monitoramento: $err",
        style: const TextStyle(color: Colors.red),
      ),
      data: (stats) => Column(
        children: [
          Card(
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.memory),
              title: const Text("CPU"),
              trailing: Text("${stats['cpuUsage']}%"),
            ),
          ),
          const SizedBox(height: 10),

          Card(
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.thermostat),
              title: const Text("Temperatura"),
              trailing: Text("${stats['temperature']} °C"),
            ),
          ),
          const SizedBox(height: 10),

          Card(
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.sd_storage),
              title: const Text("RAM"),
              trailing: Text(
                "${stats['memoryUsed']} / ${stats['memoryTotal']} GB",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
