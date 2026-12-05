
import 'package:flutter/material.dart';

import '../models/task.dart';
import '../models/user.dart';
import 'movies_page.dart';
import 'todo_page.dart';

class HomePage extends StatefulWidget {
  final User user;
  final VoidCallback onLogout;

  const HomePage({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Task> tasks = [];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        leading: Builder(
          builder: (context) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Watchlist',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      drawer: Drawer(
        width: 300,
        backgroundColor: const Color(0xFFF2F3F8),
        child: _buildMenu(context),
      ),
      body: _buildHomeContent(),
    );
  }

  // MENU CONTENT
  Widget _buildMenu(BuildContext context) {

    return Column(
      children: [

        // USER PROFILE
        Container(
          width: double.infinity,
          height: 160,
          color: const Color(0xFF2196E8),
          padding: const EdgeInsets.all(12),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              CircleAvatar(
                radius: 36,
                backgroundColor: Colors.white,
                child: Text(
                  widget.user.getInitials(),
                  style: const TextStyle(
                    color: Color(0xFF2196E8),
                    fontSize: 24,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                widget.user.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                widget.user.email,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),

        // MENU ITEMS
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [

              const SizedBox(height: 8),

              // HOME
              ListTile(
                selected: selectedIndex == 0,
                leading: const Icon(
                  Icons.home,
                  color: Color(0xFF454A52),
                ),
                title: const Text('Accueil'),

                onTap: () {
                  setState(() {
                    selectedIndex = 0;
                  });

                  Navigator.pop(context);
                },
              ),

              // TODO LIST
              ListTile(
                selected: selectedIndex == 1,
                leading: const Icon(
                  Icons.checklist,
                  color: Color(0xFF454A52),
                ),
                title: const Text('To-do List'),

                onTap: () {

                  setState(() {
                    selectedIndex = 1;
                  });

                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TodoPage(tasks: tasks),
                    ),
                  ).then((_) {
                    if (mounted) setState(() {});
                  });
                },
              ),

              // MOVIES
              ListTile(
                selected: selectedIndex == 2,
                leading: const Icon(
                  Icons.movie,
                  color: Color(0xFF454A52),
                ),
                title: const Text('Movies'),

                onTap: () {

                  setState(() {
                    selectedIndex = 2;
                  });

                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MoviesPage(),
                    ),
                  );
                },
              ),

              const Divider(height: 16),

              // LOGOUT
              ListTile(
                leading: const Icon(
                  Icons.logout,
                  color: Color(0xFFE53935),
                ),
                title: const Text('Logout'),

                onTap: () {

                  Navigator.pop(context);

                  widget.onLogout();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // MAIN HOME CONTENT
  Widget _buildHomeContent() {

    return Container(
      color: const Color(0xFFF5F6FA),

      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),

          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // WELCOME CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF16213E),
                        Color(0xFF2F6BFF),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Hello, ${widget.user.name}',

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Pick your next movie and keep the plans moving.',

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // RESPONSIVE GRID
                LayoutBuilder(
                  builder: (context, constraints) {

                    final columns =
                        constraints.maxWidth >= 700 ? 2 : 1;

                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio:
                          columns == 2 ? 1.8 : 2.4,

                      children: [

                        // MOVIES CARD
                        _FeatureCard(
                          icon: Icons.movie_filter_outlined,
                          title: 'Discover movies',
                          subtitle: 'Browse popular titles',
                          color: const Color(0xFFE8F0FF),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const MoviesPage(),
                              ),
                            );
                          },
                        ),

                        // TODO CARD
                        _FeatureCard(
                          icon: Icons.check_circle_outline,
                          title: 'My plans',
                          subtitle: '${tasks.length} saved tasks',
                          color: const Color(0xFFFFEFE7),

                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TodoPage(tasks: tasks),
                              ),
                            );

                            if (mounted) setState(() {});
                          },
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 18),

                Align(
                  alignment: Alignment.centerRight,

                  child: TextButton.icon(
                    onPressed: widget.onLogout,
                    icon: const Icon(Icons.logout),
                    label: const Text('Sign out'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// FEATURE CARD
class _FeatureCard extends StatelessWidget {

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),

      child: Ink(
        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFE6EAF2),
          ),
        ),

        child: Row(
          children: [

            Container(
              width: 58,
              height: 58,

              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Icon(
                icon,
                color: const Color(0xFF2F6BFF),
                size: 30,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF667085),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_rounded),
          ],
        ),
      ),
    );
  }
}
