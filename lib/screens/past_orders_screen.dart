import 'package:flutter/material.dart';

class PastOrdersScreen extends StatelessWidget {
  const PastOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      bottomNavigationBar: const PastOrdersBottomBar(),
      body: SafeArea(
        child: Column(
          children: [
            /// TOP BAR
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFE1C25E),
                    Color(0xFFB98945),
                  ],
                ),
              ),
              child: const Center(
                child: Text(
                  "Orders",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

            /// TABS
            Container(
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: const Center(
                        child: Text(
                          "Current",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF8D9BB0),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFFD1A64B),
                            width: 2,
                          ),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Past",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFD1A64B),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// LIST
            Expanded(
              child: ListView(
                children: const [
                  PastOrderCard(
                    orderId: "#52005",
                    price: "25 SAR",
                    date: "28 Nov 2019",
                    filledButton: true,
                  ),
                  PastOrderCard(
                    orderId: "#52006",
                    price: "25 SAR",
                    date: "28 Nov 2019",
                    filledButton: false,
                  ),
                  PastOrderCard(
                    orderId: "#52007",
                    price: "330 SAR",
                    date: "28 Nov 2019",
                    filledButton: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PastOrderCard extends StatelessWidget {
  final String orderId;
  final String price;
  final String date;
  final bool filledButton;

  const PastOrderCard({
    super.key,
    required this.orderId,
    required this.price,
    required this.date,
    required this.filledButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE4E7EC),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ORDER + DATE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Order $orderId",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2F2F2F),
                ),
              ),
              Text(
                date,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF9AA4B2),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// PRICE
          Text(
            price,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFFD1A64B),
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "Booking Date: 25 Dec. 2020, 08:30 am",
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF8D9BB0),
            ),
          ),

          const SizedBox(height: 14),

          /// BUTTON
          SizedBox(
            width: 150,
            height: 38,
            child: filledButton
                ? ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: const Color(0xFF2B2B2B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text(
                "Rate Order",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
                : OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFD1A64B)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Rate Order",
                    style: TextStyle(
                      color: Color(0xFFD1A64B),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 18,
                    color: Color(0xFFD1A64B),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PastOrdersBottomBar extends StatelessWidget {
  const PastOrdersBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: const Color(0xFF2B2B2B),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomIcon(icon: Icons.home_outlined, label: "Home"),
          BottomIcon(icon: Icons.receipt_long, label: "Orders", active: true),
          BottomIcon(icon: Icons.shopping_cart_outlined, label: "Cart"),
          BottomIcon(icon: Icons.person_outline, label: "Account"),
        ],
      ),
    );
  }
}

class BottomIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const BottomIcon({
    super.key,
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFFE1C25E) : Colors.white;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}