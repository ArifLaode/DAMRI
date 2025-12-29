import 'package:damri/Screens/Homescreen/summaryhead.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Scanhead extends StatelessWidget {
  const Scanhead({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(left: 0, right: 0, top: 50, bottom: 50),
      decoration: BoxDecoration(
        color: Colors.blue, // background FORM
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(5), bottomLeft: Radius.circular(5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SummaryHead(),
          Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: TextFormField(
              maxLength: 12,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white), // warna teks input
              cursorColor: Colors.white, // warna cursor
              decoration: InputDecoration(
                labelText: 'Masukkan nomor resi Anda!',
                labelStyle: const TextStyle(color: Colors.white),
                counterStyle: const TextStyle(color: Colors.white),

                prefixText: 'DMR-',
                prefixStyle: const TextStyle(color: Colors.white),

                suffixIcon: IconButton(
                  onPressed: () {
                    context.go('/second');
                  },
                  icon: const Icon(Icons.qr_code, color: Colors.white),
                ),

                // BORDER NORMAL
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white),
                ),

                // BORDER SAAT FOKUS
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white, width: 2),
                ),

                // BORDER SAAT ERROR
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white),
                ),

                // BORDER SAAT FOKUS + ERROR
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white, width: 2),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}