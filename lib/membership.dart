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
      "name": "Member",
      "image": "assets/images/member_card.png",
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
      "name": "Premium",
      "image": "assets/images/premium_card.png",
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
      "name": "Platinum",
      "image": "assets/images/platinum_card.png",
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
      "name": "Diamond",
      "image": "assets/images/diamond_card.png",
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
    return Scaffold(
      backgroundColor: Colors.white, // 👈 makes whole page background white
      appBar: AppBar(
        title: const Text("Membership"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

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
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 4)),
                    ],
                    image: DecorationImage(
                      image: AssetImage(tier["image"]),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 20,
                        left: 20,
                        child: Text(
                          tier["name"],
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: const Text(
                          "1234 5678 9012 3456",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        right: 20,
                        child: const Text(
                          "PT. Gading Murni",
                          style: TextStyle(fontSize: 14, color: Colors.white70),
                        ),
                      ),
                    ],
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
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                width: currentIndex == index ? 12 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentIndex == index ? Colors.blue : Colors.grey,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Membership Benefits (dynamic based on currentIndex)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: tiers[currentIndex]["benefits"].length,
              itemBuilder: (context, i) {
                final benefit = tiers[currentIndex]["benefits"][i];
                return Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Colors.grey, width: 1),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading:
                        Icon(benefit["icon"], color: Colors.blue, size: 36),
                    title: Text(
                      benefit["title"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(benefit["desc"]),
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
