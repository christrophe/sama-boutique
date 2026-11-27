import 'package:sama_boutique/controllers/cart_controller.dart';
import 'package:sama_boutique/view/card_view.dart';
import 'package:sama_boutique/view/categorie_view.dart';
import 'package:sama_boutique/view/product_view.dart';
import 'package:sama_boutique/view/profil_view.dart';
import 'package:flutter/material.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  // ✅ Déclaré ici comme variable d'état (pas dans build)
  int currentIndex = 0;

  final CartController cartController = CartController();

  // ✅ Liste des pages déclarée en dehors de build()
  final List<Widget> pages = const [
    ProductView(),
    CategorieView(),
    CardView(),
    ProfilView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Sama Boutique",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: AnimatedBuilder(
        animation: cartController,
        builder: (context, _) {
          return BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.deepPurple,
            unselectedItemColor: Colors.grey,
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: "Accueil",
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.category_outlined),
                activeIcon: Icon(Icons.category),
                label: "Catégories",
              ),
              BottomNavigationBarItem(
                icon: _CartIcon(count: cartController.totalItems, active: false),
                activeIcon: _CartIcon(count: cartController.totalItems, active: true),
                label: "Panier",
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: "Profil",
              ),
            ],
          );
        },
      ),
    );
  }
}

// Widget icône panier avec badge de quantité
class _CartIcon extends StatelessWidget {
  final int count;
  final bool active;

  const _CartIcon({required this.count, required this.active});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(active ? Icons.shopping_cart : Icons.shopping_cart_outlined),
        if (count > 0)
          Positioned(
            right: -8,
            top: -6,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                count > 99 ? '99+' : '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}

