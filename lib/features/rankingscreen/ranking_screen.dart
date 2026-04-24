import 'package:flutter/material.dart';
import 'package:mental_welness/core/constant/app_colors.dart';
import 'package:mental_welness/core/constant/app_textstyle.dart';
import 'package:mental_welness/core/constant/app_image.dart';
import 'package:mental_welness/core/widgets/appbaar_widgets.dart';

class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CommonHeader(title: "Good Morning,", subtitle: "Frede 👋"),
              const SizedBox(height: 20),
              Text(
                "Mind Perfomance\nTracker",
                style: AppTextstyle.black18bold.copyWith(fontSize: 22),
              ),

              const SizedBox(height: 20),
              TabBar(
                controller: _tabController,
                indicatorColor: AppColors.teal,
                indicatorWeight: 3,
                labelColor: AppColors.teal,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle: AppTextstyle.black14bold,
                unselectedLabelStyle: AppTextstyle.grey14,
                tabs: const [
                  Tab(text: "Activity"),
                  Tab(text: "Rankings"),
                ],
              ),

              const SizedBox(height: 10),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    const Center(child: Text("Activity Screen")),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          _userCard(),
                          const SizedBox(height: 25),
                          Center(
                            child: Text(
                              "Your result",
                              style: AppTextstyle.black14bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          _moodCard(),
                          const SizedBox(height: 20),
                          _breathCard(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _userCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: const Text("1"),
              ),
              const SizedBox(width: 10),
              const CircleAvatar(
                backgroundColor: Colors.pink,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Geremy Boundea", style: AppTextstyle.black14bold),
                    Text("Score: 9,988", style: AppTextstyle.grey12),
                  ],
                ),
              ),

              const Icon(Icons.arrow_forward_ios, size: 14),
            ],
          ),
          const Divider(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem("Breath", "3,330s", AppImage.breathimg),
              _statItem("Notes", "2,331p", AppImage.notesimg),
              _statItem("Detox", "3m", AppImage.detoximg),
            ],
          ),
        ],
      ),
    );
  }

  Widget _moodCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.softBlue,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Monthly Mood Summary",
                  style: AppTextstyle.black12semibold,
                ),
                const SizedBox(height: 6),
                Text(
                  "Good",
                  style: AppTextstyle.black18bold.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 6),
                Text(
                  "You are seeing the average percentage of your mood during the month.",
                  style: AppTextstyle.black12normal,
                ),
              ],
            ),
          ),
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: Colors.blue.shade200,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.tag_faces, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _breathCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.spa),
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Conscious Breath", style: AppTextstyle.black14bold),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.timer_outlined, size: 14, color: Colors.grey),
                    SizedBox(width: 4),
                    Text("19h 32m in total", style: TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: const [
                  Text("Last week"),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                height: 30,
                width: 60,
                decoration: BoxDecoration(
                  color: AppColors.softBlue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statItem(String title, String value, String img) {
    return Row(
      children: [
        Image.asset(img, height: 24),
        const SizedBox(width: 4),
        Column(
          children: [
            Text(title, style: AppTextstyle.grey12),
            Text(value, style: AppTextstyle.black12semibold),
          ],
        ),
      ],
    );
  }
}
