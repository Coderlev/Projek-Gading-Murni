import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({super.key});

  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int? _expandedIndex;

  // ✅ Make data constant — improves rebuild performance
  static const List<Map<String, String>> _faqData = [
    {
      'question': 'Apa itu Poppins?',
      'answer':
          'Puppins adalah platform e-commerce yang menyediakan berbagai produk dan layanan untuk hewan peliharaan Anda.'
    },
    {
      'question': 'Kenapa memilih Puppins?',
      'answer':
          'Puppins menawarkan produk berkualitas tinggi dengan harga terjangkau.'
    },
    {
      'question': 'Apa benefit menjadi membership?',
      'answer':
          'Sebagai member Puppins, Anda akan mendapatkan diskon khusus hingga 20%, akses early bird, gratis ongkir, poin reward, dan prioritas CS.'
    },
    {
      'question': 'Bagaimana cara mendaftar akun?',
      'answer':
          'Anda cukup klik tombol daftar di aplikasi Puppins, lalu isi data pribadi dengan benar.'
    },
    {
      'question': 'Apakah bisa membatalkan pesanan?',
      'answer':
          'Ya, pesanan dapat dibatalkan sebelum status berubah menjadi "Dikirim".'
    },
    {
      'question': 'Apakah tersedia layanan COD?',
      'answer':
          'Tentu, Puppins menyediakan opsi Cash on Delivery (COD) di beberapa wilayah tertentu.'
    },
    {
      'question': 'Bagaimana cara menghubungi customer service?',
      'answer':
          'Anda bisa langsung menghubungi kami melalui menu Contact Us di halaman ini.'
    },
  ];

  static const List<Map<String, dynamic>> _contactOptions = [
    {
      'icon': Icons.support_agent,
      'title': 'Customer Service',
      'color': Color(0xFF4A90E2),
      'url': 'https://loremipsum.com/cs'
    },
    {
      'icon': Icons.chat,
      'title': 'Whatsapp',
      'color': Color(0xFF25D366),
      'url': 'https://loremipsum.com/wa'
    },
    {
      'icon': Icons.photo_camera,
      'title': 'Instagram',
      'color': Color(0xFFE4405F),
      'url': 'https://www.instagram.com/angga/'
    },
    {
      'icon': Icons.facebook,
      'title': 'Facebook',
      'color': Color(0xFF1877F2),
      'url': 'https://loremipsum.com/fb'
    },
    {
      'icon': Icons.tag,
      'title': 'Twitter',
      'color': Color(0xFF1DA1F2),
      'url': 'https://loremipsum.com/x'
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF6699FF)),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: "Kembali",
        ),
        title: const Text(
          'Customer Service',
          style: TextStyle(
            fontFamily: 'Poppins',
            color: Color(0xFF6699FF),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF6699FF),
          indicatorWeight: 3,
          labelColor: const Color(0xFF6699FF),
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          tabs: const [
            Tab(text: 'FAQ'),
            Tab(text: 'Contact Us'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFAQTab(),
          _buildContactTab(),
        ],
      ),
    );
  }

  // 🟦 FAQ TAB
  Widget _buildFAQTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          itemCount: _faqData.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final faq = _faqData[index];
            final isExpanded = _expandedIndex == index;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                border: Border.all(
                  color: isExpanded
                      ? const Color(0xFF6699FF).withOpacity(0.5)
                      : Colors.grey.shade300,
                  width: isExpanded ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: isExpanded
                    ? [
                        BoxShadow(
                          color: const Color(0xFF6699FF).withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        _expandedIndex = isExpanded ? null : index;
                      });
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              faq['question']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isExpanded
                                    ? const Color(0xFF6699FF)
                                    : Colors.black87,
                              ),
                            ),
                          ),
                          AnimatedRotation(
                            duration: const Duration(milliseconds: 300),
                            turns: isExpanded ? 0.5 : 0,
                            child: const Icon(
                              Icons.keyboard_arrow_down,
                              color: Color(0xFF6699FF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  AnimatedCrossFade(
                    duration: const Duration(milliseconds: 300),
                    crossFadeState: isExpanded
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    firstChild: const SizedBox.shrink(),
                    secondChild: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6699FF).withOpacity(0.05),
                        border: Border(
                          top: BorderSide(
                            color: const Color(0xFF6699FF).withOpacity(0.2),
                          ),
                        ),
                      ),
                      child: Text(
                        faq['answer']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: Colors.grey.shade700,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // 🟩 CONTACT TAB
  Widget _buildContactTab() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      itemCount: _contactOptions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final option = _contactOptions[index];

        return AnimatedOpacity(
          duration: Duration(milliseconds: 200 + (index * 80)),
          opacity: 1,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  final Uri url = Uri.parse(option['url']);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Tidak dapat membuka ${option['title']}'),
                      ),
                    );
                  }
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: (option['color'] as Color).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          option['icon'],
                          color: option['color'],
                          size: 24,
                          semanticLabel: option['title'],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          option['title'],
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: Color(0xFF6699FF),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
