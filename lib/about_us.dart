import 'package:flutter/material.dart';

class AboutUsPage extends StatefulWidget {
  const AboutUsPage({super.key});

  @override
  State<AboutUsPage> createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔹 Widget icon dengan background biru 15%
  Widget _buildIconWithBg(String assetPath) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF386BF6).withOpacity(0.15), // background biru 15%
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.network(
        assetPath,
        height: 24,
        width: 24,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildInfoCard({
    Widget? icon,
    required String title,
    required String content,
    Color? color,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          // Shadow untuk efek 3D depth
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: -2,
          ),
          // Shadow tambahan untuk efek lebih tegas
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: -4,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title.isNotEmpty)
              Row(
                children: [
                  if (icon != null) icon,
                  if (icon != null) const SizedBox(width: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: color ?? Colors.black,
                    ),
                  ),
                ],
              ),
            if (title.isNotEmpty) const SizedBox(height: 8),
            Text(
              content,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                height: 1.5,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCultureCard() {
    final List<String> items = [
      "Great Leader",
      "Abundance",
      "Do Your Best",
      "Innovation",
      "Never Say No",
      "Good Learner",
    ];

    return Center(
      child: IntrinsicWidth(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              // Shadow untuk efek 3D depth
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: -2,
              ),
              // Shadow tambahan untuk efek lebih tegas
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, 4),
                spreadRadius: -4,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildIconWithBg(
                        'https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/logo_culture.png'),
                    const SizedBox(width: 8),
                    const Text(
                      "Culture",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: items.map((text) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: text[0],
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            TextSpan(
                              text: text.substring(1),
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                color: Colors.black,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "About Us",
          style: TextStyle(
            fontFamily: 'Poppins',
            color: Color(0xFF6699FF),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Color(0xFF74A2FF),
            ],
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: ListView(
              children: [
                // Logo Gading Murni polos
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Image.network(
                      'https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/logo_gading-removebg-preview.png',
                      height: 60,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Card Perusahaan
                _buildInfoCard(
                  icon: null,
                  title: "",
                  content:
                      "PT. Gading Murni merupakan salah satu perusahaan penyedia peralatan dan perlengkapan kantor yang terbesar dan tertua di Indonesia Yang didirikan pada tahun 1948. Selama lebih dari tujuh dekade, Gading Murni mengembangkan bisnisnya dengan 7 kategori produk yaitu: Stationery, Office Furniture & equipment, Office Automation, Custom interior design & Contractor, Information Technology, Digital Printing, CyberSecurity System & Business Solutions. Di Indonesia, Gading Murni melayani lebih dari 5.000 perusahaan dari berbagai sektor termasuk Pemerintahan. Gading Murni menyediakan lebih dari 120.000 produk.",
                ),
                const SizedBox(height: 28), // Gap lebih luas

                // Card Visi
                _buildInfoCard(
                  icon: _buildIconWithBg(
                      'https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/logo_visi.png'),
                  title: "Visi",
                  content:
                      "Gading Murni memiliki visi untuk menjadi yang terdepan sepanjang masa dalam menciptakan nilai tambah bagi bisnis dan kebutuhan kantor anda",
                  color: Colors.blue,
                ),
                const SizedBox(height: 28), // Gap lebih luas

                // Card Misi
                _buildInfoCard(
                  icon: _buildIconWithBg(
                      'https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/logo_misi.png'),
                  title: "Misi",
                  content:
                      "Tidak hanya menjual produk-produk berkualitas tinggi, tetapi kami juga memberikan layanan terbaik yang dapat diandalkan dalam memenuhi kebutuhan kantor. Ini adalah semangat kami untuk membangun hubungan jangka panjang dengan pelanggan dan orang-orang yang mendukung bisnis kami. "
                      'Kami menciptakan nilai tambah bagi bisnis Anda'
                      "; Pernyataan ini membentuk perilaku kami untuk memberikan kinerja yang konsisten dan terbaik bagi seluruh stakeholders.",
                  color: Colors.blue,
                ),
                const SizedBox(height: 28), // Gap lebih luas

                // Card Culture
                _buildCultureCard(),
                const SizedBox(height: 28), // Gap lebih luas
              ],
            ),
          ),
        ),
      ),
    );
  }
}
