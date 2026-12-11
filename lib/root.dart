import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/friends/views/friends_view.dart';
import 'package:wishbin/features/home/views/home_view.dart';
import 'package:wishbin/features/profile/views/profile_view.dart';
import 'package:wishbin/features/wishlist/views/wishlist_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController controller;
  late List<Widget> screens;
  int currentScreen = 0;
  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: currentScreen);
    screens = [
      HomeView(onViewAllTap: showWishlist),
      FriendsView(),
      WishlistView(),
      ProfileView(),
    ];
  }

  void showWishlist() {
    setState(() {
      currentScreen = 2;
    });
    controller.jumpToPage(currentScreen);
  }

  void showAddBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.primary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return const SizedBox(
          height: 600,
          child: Center(
            child: Text(
              'Add New Item',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        physics: NeverScrollableScrollPhysics(),
        children: screens,
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: BottomNavigationBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedIconTheme: IconThemeData(size: 30, color: Colors.black),

          unselectedIconTheme: const IconThemeData(
            size: 30,
            color: Colors.white,
          ),
          selectedItemColor: Colors.black87,
          unselectedItemColor: Colors.black87,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
          currentIndex: currentScreen >= 2 ? currentScreen + 1 : currentScreen,

          onTap: (index) {
            // Center Add Button
            if (index == 2) {
              showAddBottomSheet();
              return;
            }

            // Update Selected Screen
            setState(() {
              currentScreen = index > 2 ? index - 1 : index;
            });

            controller.jumpToPage(currentScreen);
          },

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, color: Colors.black87),
              activeIcon: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.rootIcon,
                  shape: BoxShape.circle,
                  border: Border.all(width: 1, color: AppColors.rootIcon),
                ),
                child: Icon(Icons.home_outlined, color: Colors.black),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline, color: Colors.black87),
              activeIcon: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.rootIcon,
                  shape: BoxShape.circle,
                  border: Border.all(width: 1, color: AppColors.rootIcon),
                ),
                child: Icon(Icons.people_outline, color: Colors.black),
              ),
              label: "Friends",
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border, color: Colors.black87),
              activeIcon: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.rootIcon,
                  shape: BoxShape.circle,
                  border: Border.all(width: 1, color: AppColors.rootIcon),
                ),
                child: Icon(Icons.favorite_border, color: Colors.black),
              ),
              label: "Wishlist",
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person, color: Colors.black87),
              activeIcon: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.rootIcon,
                  shape: BoxShape.circle,
                  border: Border.all(width: 1, color: AppColors.rootIcon),
                ),
                child: Icon(CupertinoIcons.person, color: Colors.black),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
