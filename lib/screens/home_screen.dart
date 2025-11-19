import 'package:flutter/material.dart';
import '../widgets/category_card.dart';
import '../widgets/activity_item.dart';
import '../models/activity.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Activity> activities = [
    Activity(title: "Meditation", date: "Nov 13, 2025", type: "mind", count: 1),
    Activity(title: "Hydrate", date: "Nov 12, 2025", type: "hydration", count: 3),
    Activity(title: "Reading", date: "Nov 12, 2025", type: "mind", count: 2),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7F4F2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to WellTime 🌿",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Track your wellness activities",
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 25),
              const Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              SizedBox(
                height: 115,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    CategoryCard(label: "Sleep", icon: Icons.bedtime, onTap: () {}),
                    const SizedBox(width: 15),
                    CategoryCard(label: "Hydrate", icon: Icons.water_drop, onTap: () {}),
                    const SizedBox(width: 15),
                    CategoryCard(label: "Read", icon: Icons.menu_book_rounded, onTap: () {}),
                    const SizedBox(width: 15),
                    CategoryCard(label: "Meditate", icon: Icons.self_improvement, onTap: () {}),
                    const SizedBox(width: 15),
                    CategoryCard(label: "Workout", icon: Icons.fitness_center, onTap: () {}),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              const Text(
                "Recent Activities",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              Column(
                children: activities.map((a) => ActivityItem(activity: a)).toList(),
              ),

              const SizedBox(height: 18),

              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade600,
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Add activity clicked')),
                    );
                  },
                  child: const Text("Add Activity"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
