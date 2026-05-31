import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  void tampilDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Jadwalkan Kunjungan?"),
          content: const Text(
            "Apakah Anda ingin menjadwalkan kunjungan ke shelter akhir pekan ini?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "OK",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(15),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // GAMBAR KUCING
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: AssetImage('assets/img/kucing.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // NAMA
            const Text(
              "Luna",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // DETAIL
            const Row(
              children: [
                Icon(Icons.cake, color: Colors.red),
                SizedBox(width: 8),
                Text(
                  "Umur : 2 Tahun",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 8),

            const Row(
              children: [
                Icon(Icons.pets, color: Colors.red),
                SizedBox(width: 8),
                Text(
                  "Jenis : Kucing Persia",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 8),

            const Row(
              children: [
                Icon(Icons.health_and_safety, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  "Vaksin : Lengkap",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 15),

            const Text(
              "Luna adalah kucing Persia yang sehat, ramah, aktif bermain, dan sangat cocok untuk menjadi teman di rumah. Luna telah mendapatkan vaksin lengkap dan siap untuk diadopsi.",
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  tampilDialog(context);
                },
                child: const Text(
                  "Ajukan Adopsi",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}