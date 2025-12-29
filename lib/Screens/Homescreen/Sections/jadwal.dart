import 'package:flutter/material.dart';

class JadwalSection extends StatelessWidget {
  const JadwalSection({super.key});
  
  @override
  Widget build(BuildContext context) {
    final hasData = true;

    if (!hasData) {
      return Container(
        height: 150,
        width: double.infinity,
        color: Colors.white,
        child: Center(
          child: Text(
            'Belum ada data yang ditemukan',
            style: TextStyle(color: Colors.grey),
          ),
        )
      );
    }

    return Container(
      height: 150,
      color: Colors.white,
      child: Center(
        child: Column(
          children: [
            Text('Paket Anda diperkirankan Sampai pada'),
            Text('12 Jam', style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 32,
            )),
            IconButton(onPressed:  () {}, icon: Icon(Icons.arrow_forward)),
            Text('Selengkapnya..')
          ],
        )
      ),
    );
  }
}