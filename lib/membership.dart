import 'package:flutter/material.dart';

class MembershipPage extends StatefulWidget {
  const MembershipPage({super.key});

  @override
  State<MembershipPage> createState() => _MembershipPageState();
}

class _MembershipPageState extends State<MembershipPage> {
  final PageController _pageController = PageController();

  final List<Map<String, dynamic>> tiers = [
    {
      "name": " ",
      "image":
          "https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/member_card.png",
      "color": const Color(0xFF2196F3),
      "benefits": [
        {
          "icon": Icons.design_services,
          "title": "Free Design",
          "desc": "Desain premium & konsultasi full."
        },
        {
          "icon": Icons.card_membership,
          "title": "Membership Points",
          "desc": "Cashback 2,5% setiap pembelian."
        },
        {
          "icon": Icons.local_drink,
          "title": "Unlimited Ink Refill",
          "desc": "Refill tanpa batas untuk semua produk."
        },
        {
          "icon": Icons.security,
          "title": "Warranty 2 Years",
          "desc": "Garansi penuh hingga 2 tahun."
        },
        {
          "icon": Icons.discount,
          "title": "Discount",
          "desc": "Discount 2,5% setiap pembelian."
        }
      ]
    },
    {
      "name": " ",
      "image":
          "https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/premium_card.png",
      "color": const Color(0xFF3D3D3D),
      "benefits": [
        {
          "icon": Icons.design_services,
          "title": "Free Design",
          "desc": "Desain premium & konsultasi full."
        },
        {
          "icon": Icons.card_membership,
          "title": "Membership Points",
          "desc": "Cashback 5% setiap pembelian."
        },
        {
          "icon": Icons.local_drink,
          "title": "Unlimited Ink Refill",
          "desc": "Refill tanpa batas untuk semua produk."
        },
        {
          "icon": Icons.security,
          "title": "Warranty 2 Years",
          "desc": "Garansi penuh hingga 2 tahun."
        },
        {
          "icon": Icons.discount,
          "title": "Discount",
          "desc": "Discount 5% setiap pembelian."
        }
      ]
    },
    {
      "name": " ",
      "image":
          "https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/platinum_card.png",
      "color": const Color(0xFFADADAD),
      "benefits": [
        {
          "icon": Icons.design_services,
          "title": "Free Design",
          "desc": "Desain premium & konsultasi full."
        },
        {
          "icon": Icons.card_membership,
          "title": "Membership Points",
          "desc": "Cashback 7,5% setiap pembelian."
        },
        {
          "icon": Icons.local_drink,
          "title": "Unlimited Ink Refill",
          "desc": "Refill tanpa batas untuk semua produk."
        },
        {
          "icon": Icons.security,
          "title": "Warranty 2 Years",
          "desc": "Garansi penuh hingga 2 tahun."
        },
        {
          "icon": Icons.card_giftcard,
          "title": "Exclusive Gift",
          "desc": "Hadiah eksklusif untuk transaksi di atas Rp 1.000.000."
        },
        {
          "icon": Icons.discount,
          "title": "Discount",
          "desc": "Discount 7,5% setiap pembelian."
        }
      ]
    },
    {
      "name": " ",
      "image":
          "https://raw.githubusercontent.com/Coderlev/ImagesGM/refs/heads/main/images/diamond_card.png",
      "color": const Color(0xFF4A90E2),
      "benefits": [
        {
          "icon": Icons.design_services,
          "title": "Free Design",
          "desc": "Desain premium & konsultasi full."
        },
        {
          "icon": Icons.card_membership,
          "title": "Membership Points",
          "desc": "Cashback 10% setiap pembelian."
        },
        {
          "icon": Icons.local_drink,
          "title": "Unlimited Ink Refill",
          "desc": "Refill tanpa batas untuk semua produk."
        },
        {
          "icon": Icons.security,
          "title": "Warranty 2 Years",
          "desc": "Garansi penuh hingga 2 tahun."
        },
        {
          "icon": Icons.card_giftcard,
          "title": "Exclusive Gift",
          "desc": "Hadiah eksklusif untuk transaksi di atas Rp 1.000.000."
        },
        {
          "icon": Icons.discount,
          "title": "Discount",
          "desc": "Discount 10% setiap pembelian."
        }
      ]
    },
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tierColor = tiers[currentIndex]["color"] as Color;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Animated Background Gradient
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  tierColor.withOpacity(0.05),
                  tierColor.withOpacity(0.1),
                  Colors.white,
                ],
              ),
            ),
          ),

          // Main Content
          Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: const Text(
                  "Membership",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1976D2),
                  ),
                ),
                centerTitle: true,
                foregroundColor: Colors.black,
              ),
              _buildContent(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Expanded(
      child: Column(
        children: [
          const SizedBox(height: 24),

          // Swipeable Membership Cards
          SizedBox(
            height: 220,
            child: PageView.builder(
              controller: _pageController,
              itemCount: tiers.length,
              onPageChanged: (index) {
                setState(() => currentIndex = index);
              },
              itemBuilder: (context, index) {
                final tier = tiers[index];
                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: tier["color"].withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      children: [
                        Image.network(
                          tier["image"],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: tier["color"],
                              child: const Center(
                                child: Icon(Icons.error, color: Colors.white),
                              ),
                            );
                          },
                        ),
                        Positioned(
                          top: 20,
                          left: 20,
                          child: Text(
                            tier["name"],
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 20,
                          right: 20,
                          child: const Text(
                            "PT. Gading Murni",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              color: Colors.white70,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Page indicator (dots)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              tiers.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                width: currentIndex == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? tiers[currentIndex]["color"]
                      : tiers[currentIndex]["color"].withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Membership Benefits Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                    color: tiers[currentIndex]["color"],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "Benefit ${tiers[currentIndex]["name"]}",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: tiers[currentIndex]["color"],
                  ),
                ),
              ],
            ),
          ),

          // Membership Benefits (dynamic based on currentIndex)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: tiers[currentIndex]["benefits"].length,
              itemBuilder: (context, i) {
                final benefit = tiers[currentIndex]["benefits"][i];
                final tierColor = tiers[currentIndex]["color"] as Color;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: tierColor.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: tierColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        benefit["icon"],
                        color: tierColor,
                        size: 28,
                      ),
                    ),
                    title: Text(
                      benefit["title"],
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: tierColor,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        benefit["desc"],
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: Color(0xFF546E7A),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
