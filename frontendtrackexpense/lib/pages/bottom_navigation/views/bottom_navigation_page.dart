import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/pages/bottom_navigation/provider/bottom_navigation_provider.dart';
import 'package:frontendtrackexpense/pages/graph_page/views/graph_page.dart';
import 'package:frontendtrackexpense/pages/home_page/views/home_page.dart';
import 'package:provider/provider.dart';

class BottomNavigationPage extends StatelessWidget {
  const BottomNavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    final tertiaryColor = Theme.of(context).colorScheme.tertiary;
    return Consumer<BottomNavigationProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          body: IndexedStack(
            index: provider.index,
            children: const [HomePage(), GraphPage()],
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(40),
            ),
            elevation: 2,
            child: FloatingActionButton(
              backgroundColor: Colors.transparent,
              onPressed: () {},
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  gradient: LinearGradient(
                    begin: AlignmentGeometry.topLeft,
                    end: AlignmentGeometry.bottomRight,
                    colors: [primaryColor, secondaryColor, tertiaryColor],
                  ),
                ),
                child: const Icon(CupertinoIcons.add, color: Colors.white),
              ),
            ),
          ),

          bottomNavigationBar: Card(
            elevation: 4,
            child: BottomNavigationBar(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              currentIndex: provider.index,
              onTap: provider.toggleIndex,
              elevation: 2,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard),
                  label: "Dashboard",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.graph_square_fill),
                  label: "Graph",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
