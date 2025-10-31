import 'package:flutter/material.dart';


void main() {
  runApp(const Privacy());
}

class Privacy extends StatelessWidget {
  const Privacy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Privacy Policy',style: TextStyle(color: Colors.white),),
        backgroundColor: const Color(0xFF650109),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Privacy Policy - Arcultural', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(height: 5),
            Text('Kami menghargai dan melindungi privasi pengguna yang mengakses layanan kami'
            'Informasi pribadi yang kami kumpulkan, seperti nama, alamat email, atau data lain yang relevan, digunakan semata-mata untuk keperluan peningkatan layanan dan komunikasi yang lebih baik dengan pengguna'
            'Kami berkomitmen untuk tidak menjual, menyebarkan, atau membagikan data pribadi kepada pihak ketiga tanpa izin pengguna.', style: TextStyle(fontWeight: FontWeight.normal),textAlign: TextAlign.justify,),
          SizedBox(height: 10,),
          Text('Kami dapat menggunakan data pengguna untuk analisis internal, seperti peningkatan kualitas konten, pengalaman pengguna, dan pengembangan fitur baru. Dalam beberapa kasus, kami mungkin menggunakan layanan pihak ketiga (seperti analitik atau pembayaran), namun kami memastikan bahwa pihak-pihak tersebut juga mematuhi standar perlindungan data yang berlaku.',style: TextStyle(fontWeight: FontWeight.normal),textAlign: TextAlign.justify ,),
          SizedBox(height: 10,),
          Text('Keamanan informasi pengguna menjadi prioritas kami. Kami menerapkan langkah-langkah teknis dan administratif untuk melindungi data dari akses tidak sah, penyalahgunaan, atau kebocoran. Dengan menggunakan layanan kami, pengguna dianggap telah membaca, memahami, dan menyetujui kebijakan privasi ini. Kami dapat memperbarui kebijakan ini sewaktu-waktu dan akan memberitahukan perubahan melalui platform resmi kami.',style: TextStyle(fontWeight: FontWeight.normal),textAlign: TextAlign.justify ,)

          ],
          
        ),
      ),
      
      
    );
  }
}