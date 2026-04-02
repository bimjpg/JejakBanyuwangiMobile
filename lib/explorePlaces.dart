import 'package:flutter/material.dart';

void main() {
  runApp(const ExplorePlacesApp());
}

class ExplorePlacesApp extends StatelessWidget {
  const ExplorePlacesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Explore Places',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2F9FD), // Latar belakang biru muda
        primaryColor: const Color(0xFF1E3A5F), // Warna primer biru tua
        fontFamily: 'Roboto', // Ganti dengan font kustom Anda jika perlu
      ),
      home: const ExplorePlacesScreen(),
    );
  }
}

class ExplorePlacesScreen extends StatelessWidget {
  const ExplorePlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Latar belakang gradien biru-putih kustom
      backgroundColor: Colors.transparent, // Penting untuk gradien
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFE0F7FA), // Biru muda di atas
                  Color(0xFF1E3A5F), //Biru dibawah
                ],
              ),
            ),
          ),
          _buildContent(context),
        ],
      ),
    );
  }

  // Konten utama halaman
  Widget _buildContent(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

            // Header (Profil dan Menu)
            _buildHeader(),

            const SizedBox(height: 20),

            // Judul Utama dengan Bayangan
            const Text(
              'Explore Places',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A5F),
                shadows: [
                  Shadow(
                    blurRadius: 10.0,       // Kehalusan bayangan (makin besar makin pudar)
                    color: Colors.black26,  // Warna bayangan (hitam transparan)
                    offset: Offset(2.0, 2.0), // Posisi bayangan (geser kanan 2.0, bawah 2.0)
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Bagian Tempat Tanggal 1
            _buildPlaceSection(
              context,
              'Available 25 Feb 2026',
              _buildDate1Places(),
            ),

            const SizedBox(height: 25),

            // Bagian Tempat Tanggal 2
            _buildPlaceSection(
              context,
              'Available 26 Feb 2026',
              _buildDate2Places(),
            ),

            const SizedBox(height: 30), // Padding bawah tambahan
          ],
        ),
      ),
    );
  }


  // Header (Profil dan Menu Button)
  Widget _buildHeader() {
    return Row(
      children: [
        // Widget Profil Kustom
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFFFD54F), // Kuning profil
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Center(
                      child: Icon(Icons.person, color: Color(0xFFFFD54F), size: 20),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(1.5),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFB300), // Kuning lencana
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              const Text(
                'Indah',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
        ),
        const Spacer(),
        // Menu Button
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: const Center(
            child: Icon(Icons.menu, color: Colors.black),
          ),
        ),
      ],
    );
  }

  // Widget Bagian Tempat
  Widget _buildPlaceSection(BuildContext context, String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF000000),
          ),
        ),
        const SizedBox(height: 15),
        content,
      ],
    );
  }

  // Grid Kartu Tanggal 1 (2x2)
  Widget _buildDate1Places() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Nonaktifkan scroll internal grid
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 0.75, // Sesuaikan proporsi kartu
      children: const [
        CustomPlaceCard(
          imageUrl: 'assets/images/acidicLake.jpg',
          name: 'Kawah Ijen',
          location: 'Desa Tamansari, Kabupaten Banyuwangi',
          rating: 4.9,
          reviews: 455,
        ),
        CustomPlaceCard(
          imageUrl: 'assets/images/baluran.jpg',
          name: 'Baluran',
          location: 'Kabupaten Situbondo, Jawa Timur',
          rating: 4.9,
          reviews: 455,
        ),
        CustomPlaceCard(
          imageUrl: 'assets/images/baluran.jpg',
          name: 'Green Island',
          location: 'Dusun Pancer, Kabupaten Banyuwangi',
          rating: 4.9,
          reviews: 455,
        ),
        CustomPlaceCard(
          imageUrl: 'assets/images/baluran.jpg',
          name: 'Pulau Tabuhan',
          location: 'Desa Bangsring, Kabupaten Banyuwangi',
          rating: 4.9,
          reviews: 455,
        ),
      ],
    );
  }

  // Row Kartu Tanggal 2 (2 kartu dalam satu baris)
  Widget _buildDate2Places() {
    return Row(
      children: const [
        Expanded(
          child: CustomPlaceCard(
            imageUrl: 'assets/images/de-djawatan.jp.jpg',
            name: 'De-Djawatan',
            location: 'Purwosari, Kabupaten Banyuwangi',
            rating: 4.9,
            reviews: 455,
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: CustomPlaceCard(
            imageUrl: 'assets/images/baluran.jpg',
            name: 'Kawah Ijen',
            location: 'Desa Tamansari, Kabupaten Banyuwangi',
            rating: 4.9,
            reviews: 455,
          ),
        ),
      ],
    );
  }
}

// Widget Kartu Tempat Kustom
class CustomPlaceCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String location;
  final double rating;
  final int reviews;

  const CustomPlaceCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.location,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),  // Melengkung kiri atas
            topRight: Radius.circular(20), // Melengkung kanan atas),
            ),
            child: Image.asset(
              imageUrl,
              width: double.infinity,
              height: 130, // Sesuaikan tinggi gambar kartu
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E3A5F),
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  location,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 10),
                    const SizedBox(width: 5),
                    Text(
                      rating.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '($reviews Review)',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}