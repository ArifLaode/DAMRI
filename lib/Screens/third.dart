import 'package:damri/Services/cache_service.dart';
import 'package:damri/widget/tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:damri/widget/app_bar.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(title: const Text('Riwayat Scan QR')),
      body: FutureBuilder<List<String>>(
        future: CacheService.getAll(),
        builder: (context, snapshot) {
          /// loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          /// error
          if (snapshot.hasError) {
            return const Center(
              child: Text('Terjadi kesalahan saat memuat data'),
            );
          }

          final data = snapshot.data ?? [];

          /// empty state
          if (data.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada QR yang tersimpan',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          /// list data
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: data.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final qr = data[index];

              return ListTile(
                leading: const Icon(Icons.qr_code),
                title: Text(
                  qr,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('QR tersimpan'),
              );

            },
          );
        },
      ),
      bottomNavigationBar: CustomTab(),
    );
  }
}
