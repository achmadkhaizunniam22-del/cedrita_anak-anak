import 'package:flutter/material.dart';
import 'read_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buku Cerita')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          bigBookCard(
            context,
            'Si Kancil dan Buaya',
            'images/Gambar1.png',
            'Suatu hari, Si Kancil ingin menyeberang sungai untuk makan buah di seberang, tapi sungai itu penuh buaya lapar.Kancil pun bersiasat, "Hai Buaya! Raja hutan ingin memberi kalian daging segar. Berbarislah agar aku bisa menghitung jumlah kalian!"Percaya begitu saja, para buaya berbaris hingga ke seberang. Kancil melompat-lompat di atas punggung mereka sambil menghitung, "Satu, dua, tiga..." sampai ia tiba di daratan seberang.Sambil berlari menjauh, Kancil tertawa, "Terima kasih sudah jadi jembatanku, Buaya!" Para buaya pun sadar mereka telah tertipu.',
          ),
          bigBookCard(
            context,
            'Malin Kundang',
            'images/Gambar2.png',
            'Malin adalah pemuda miskin yang merantau dan menjadi kaya raya. Saat kembali ke kampung halaman dengan kapal megahnya, ia malu mengakui ibunya yang tua dan renta di depan istrinya.Malin membentak dan mengusir ibunya sendiri. Karena sakit hati, sang ibu berdoa dan mengutuknya. Seketika, badai besar datang dan Malin Kundang berubah menjadi batu dalam posisi bersujud.',
          ),
          bigBookCard(
            context,
            'Sangkuriang',
            'images/Gambar3.png',
            'Sangkuriang tanpa sengaja jatuh cinta pada ibunya sendiri, Dayang Sumbi. Untuk mencegah pernikahan, Dayang Sumbi meminta syarat: membuat danau dan perahu dalam satu malam.Sangkuriang hampir berhasil dengan bantuan jin, namun gagal karena tipu daya Dayang Sumbi yang mempercepat fajar. Karena marah, Sangkuriang menendang perahu tersebut hingga terbalik dan menjadi Gunung Tangkuban Parahu.',
          ),
          bigBookCard(
            context,
            'Kura-kura dan Monyet',
            'images/Gambar4.png',
            'Kura-kura dan Monyet bersahabat dan menanam pohon pisang bersama. Pohon kura-kura tumbuh subur dan berbuah lebat, sementara pohon monyet mati karena tidak dirawat.Monyet yang iri menawarkan diri untuk membantu memanjat dan memetikkan pisang kura-kura. Namun, setelah sampai di atas, Monyet justru memakan semua pisang yang matang sendirian tanpa membaginya ke kura-kura yang menunggu di bawah.Kura-kura yang kecewa akhirnya meminta bantuan teman-temannya untuk menggoyang pohon itu atau memasang duri di batangnya. Monyet pun terjatuh dan kapok atas keserakahannya. Sejak saat itu, kura-kura lebih berhati-hati dalam memilih teman.',
          ),
          bigBookCard(
            context,
            'Asal-usul Danau Toba',
            'images/Gambar5.png',
            'Seorang pemuda bernama Toba menangkap seekor ikan mas ajaib yang berubah menjadi wanita cantik. Toba menikahinya dengan syarat: ia tidak boleh membocorkan asal-usul istrinya bahwa ia adalah seekor ikan.Tahun berlalu, mereka memiliki anak bernama Samosir yang sangat lahap. Suatu hari, Samosir memakan bekal ayahnya hingga habis. Toba yang sangat marah pun berteriak, "Dasar kau anak ikan!"Seketika, langit mendung dan hujan turun sangat lebat. Sang istri menghilang, dan lembah tempat mereka tinggal tenggelam menjadi sebuah danau besar yang kini disebut Danau Toba, dengan sebuah pulau di tengahnya yang dinamakan Pulau Samosir.',
          ),
        ],
      ),
    );
  }

  Widget bigBookCard(
    BuildContext context,
    String title,
    String image,
    String story,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ReadPage(title: title, story: story, image: image),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                image,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
