import 'package:damri/Controller/timeline_controller.dart';
import 'package:damri/Services/cache_service.dart';
import 'package:damri/widget/timeline.dart';
import 'package:damri/widget/timeline_node.dart';
import 'package:damri/widget/app_bar.dart';
import 'package:damri/widget/tab_bar.dart';
import 'package:flutter/material.dart';

class ProcessScreen extends StatefulWidget {
  final String qr;
  const ProcessScreen({super.key, required this.qr});

  @override
  State<ProcessScreen> createState() => _ProcessScreenState();
}

class _ProcessScreenState extends State<ProcessScreen> {
  late final List<Map<String, String>> checkpoints;
  TimelineController? timelineController;

  @override
  void initState() {
    super.initState();

    checkpoints = [
      {"name": "Pangkalan Damri", "time": "2 jam 10 menit lalu"},
      {"name": "Pelabuhan Torobulu", "time": "1 jam 58 menit lalu"},
      {"name": "Pelabuhan Tampo", "time": "1 jam 32 menit lalu"},
      {"name": "Tampo", "time": "1 jam 10 menit lalu"},
      {"name": "Bonea", "time": "58 menit lalu"},
      {"name": "Raha", "time": "45 menit lalu"},
      {"name": "Mabodo", "time": "40 menit lalu"},
      {"name": "Lagadi", "time": "35 menit lalu"},
      {"name": "Lasosodo", "time": "30 menit lalu"},
      {"name": "Kafofo", "time": "25 menit lalu"},
      {"name": "Lasehao", "time": "20 menit lalu"},
      {"name": "Wakumoro", "time": "15 menit lalu"},
      {"name": "Wakuru", "time": "12 menit lalu"},
      {"name": "Lombe", "time": "10 menit lalu"},
      {"name": "Lakudo", "time": "8 menit lalu"},
      {"name": "Lolibu", "time": "5 menit lalu"},
      {"name": "Langkomu", "time": "2 menit lalu"},
      {"name": "Mawasangka", "time": "Baru saja"},
    ];

    timelineController = TimelineController(
      activeIndex: checkpoints.length - 1,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      timelineController?.scrollToActive();
      await _handleQR(widget.qr);
    });
  }

  @override
  void dispose() {
    timelineController?.dispose();
    super.dispose();
  }

  Future<void> _handleQR(String qr) async {
    debugPrint('QR Code diterima: $qr');

    final cachedList = await CacheService.getAll();

    if (!cachedList.contains(qr)) {
      await CacheService.saveQr(qr);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('QR valid dan disimpan: $qr')),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('QR sudah pernah diproses')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(title: const Text('Detail Paket Anda')),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 4),
                blurRadius: 4,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ===== STATUS =====
              Text(
                'Status Paket (Resi: ${widget.qr})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Paket sedang dalam perjalanan',
                style: TextStyle(color: Colors.green),
              ),

              const SizedBox(height: 16),

              /// ===== TIMELINE =====
              SizedBox(
                height: 80,
                child: SingleChildScrollView(
                  controller: timelineController?.scrollController,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(checkpoints.length, (index) {
                      final isActive = index == checkpoints.length - 1;

                      return Row(
                        children: [
                          TimelineNode(
                            name: checkpoints[index]['name']!,
                            isActive: isActive,
                          ),
                          if (index != checkpoints.length - 1)
                            TimelineLine(isActive: index < checkpoints.length - 1),
                        ],
                      );
                    }),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              const Divider(),

              /// ===== DETAIL CHECKPOINT =====
              Column(
                children: checkpoints.map((cp) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cp['name']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Telah sampai',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                cp['time']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomTab(),
    );
  }
}
