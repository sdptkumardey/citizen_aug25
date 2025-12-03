import 'package:flutter/material.dart';

// Import your project pages
import 'package:citizen_aug25/screen/project_alcps.dart';
import 'package:citizen_aug25/screen/project_sui_dhaga.dart';
import 'package:citizen_aug25/screen/project_homeopath.dart';

class ProjectHome extends StatefulWidget {
  static String id = 'project_home';
  const ProjectHome({super.key});

  @override
  State<ProjectHome> createState() => _ProjectHomeState();
}

class _ProjectHomeState extends State<ProjectHome> with TickerProviderStateMixin {
  // ✅ Project list
  final List<_ProjectItem> _allItems = [
    _ProjectItem(
      "Amarpati Lions Citizens Public School",
      Icons.school,
      ProjectAlcps.id,
      assetImage: "images/alcps-logo.png",
    ),
    _ProjectItem(
      "Sui Dhaga",
      Icons.volunteer_activism,
      ProjectSuidhaga.id,
      assetImage: "images/sui-dhaga.png",
    ),
    _ProjectItem(
      "Free Homeopathy Center",
      Icons.medical_services_outlined,
      ProjectHomeopath.id,
      assetImage: "images/homeopath.png",
    ),
  ];

  final List<_ProjectItem> _visibleItems = [];
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  // Smooth animated list entry
  void _loadItems() async {
    for (int i = 0; i < _allItems.length; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      _visibleItems.add(_allItems[i]);
      _listKey.currentState?.insertItem(_visibleItems.length - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Permanent Projects',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("images/moroccan-flower.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              const Color(0xAAFFCF01).withOpacity(0.8),
              BlendMode.overlay,
            ),
          ),
        ),
        child: AnimatedList(
          key: _listKey,
          padding: const EdgeInsets.all(12),
          initialItemCount: _visibleItems.length,
          itemBuilder: (context, index, animation) {
            final item = _visibleItems[index];
            return _buildAnimatedItem(item, animation);
          },
        ),
      ),
    );
  }

  Widget _buildAnimatedItem(_ProjectItem item, Animation<double> animation) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1, 0), // Slide in from right
        end: const Offset(0, 0),
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
      child: FadeTransition(
        opacity: animation,
        child: Card(
          elevation: 4,
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: InkWell(
            onTap: () => Navigator.pushNamed(context, item.route),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: Row(
                children: [
                  item.assetImage != null
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      item.assetImage!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  )
                      : Icon(
                    item.icon,
                    size: 50,
                    color: const Color(0Xff00529c),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Data model for each project card
class _ProjectItem {
  final String title;
  final IconData icon;
  final String route;
  final String? assetImage;
  _ProjectItem(this.title, this.icon, this.route, {this.assetImage});
}
