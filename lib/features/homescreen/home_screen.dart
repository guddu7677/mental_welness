import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:mental_welness/core/constant/app_colors.dart';
import 'package:mental_welness/core/constant/app_image.dart';
import 'package:mental_welness/core/constant/app_textstyle.dart';
import 'package:mental_welness/core/widgets/appbaar_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CommonHeader(title: "Good Morning,", subtitle: "Frede 👋"),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Thursday, 16 Oct", style: AppTextstyle.black14bold),
                  _addButton(),
                ],
              ),
              const SizedBox(height: 20),
              _dateSelector(),
              const SizedBox(height: 20),
              Text("Consistency score", style: AppTextstyle.black18bold),
              const SizedBox(height: 15),
              _consistencyGraph(),
              const SizedBox(height: 25),
              Center(
                child: Text(
                  "Favorite activities",
                  style: AppTextstyle.black16bold,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _activityCard(
                    "Mind \nDetox",
                    AppColors.mindDetox,
                    AppImage.detoximg,
                    "13h",
                  ),
                  _activityCard(
                    "Gratitude Notes",
                    AppColors.gratitude,
                    AppImage.notesimg,
                    "34h",
                  ),
                  _activityCard(
                    "Conscious Breath",
                    AppColors.breathing,
                    AppImage.breathimg,
                    "34h",
                  ),
                ],
              ),
              const SizedBox(height: 25),
              Text("Trending", style: AppTextstyle.black16bold),
              const SizedBox(height: 10),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, "/DoctorScreen");
                },
                child: _trendingCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addButton() {
    return Container(
      height: 32,
      width: 32,
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.add, size: 18),
    );
  }

  Widget _dateSelector() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) {
          bool isSelected = index == 1;
          return Container(
            margin: const EdgeInsets.only(right: 10),
            child: isSelected
                ? CustomPaint(
                    painter: HalfBorderPainter(
                      leftColor: Colors.white.withOpacity(0.6),
                      rightColor:  AppColors.primaryPurple,
                      borderWidth: 2.5,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: AppColors.teal,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          "${21 + index}",
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        "${21 + index}",
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }

  Widget _consistencyGraph() {
    final heights = [40.0, 50.0, 55.0, 75.0, 65.0, 30.0, 45.0];

    return SizedBox(
      height: 130,
      child: Stack(
        children: [
          Positioned(
            top: 35,
            left: 0,
            right: 0,
            child: Row(
              children: List.generate(
                40,
                (index) => Expanded(
                  child: Container(height: 1, color: Colors.grey.shade400),
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                "Avg. 12.3%",
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (index) {
              bool isSelected = index == 4;
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: heights[index],
                    width: 30,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.teal : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        isSelected ? "12.4" : "",
                        style: const TextStyle(
                          fontSize: 6,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.teal : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? AppColors.teal : AppColors.border,
                      ),
                    ),
                    child: Text(
                      ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"][index],
                      style: TextStyle(
                        fontSize: 10,
                        color: isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _activityCard(
    String title,
    Color color,
    String imagePath,
    String time,
  ) {
    return Container(
      height: 125,
      width: 105,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.timer_outlined,
                size: 14,
                color: Colors.black.withOpacity(0.6),
              ),
              const SizedBox(width: 4),
              Text(time, style: const TextStyle(fontSize: 12)),
            ],
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Image.asset(imagePath, height: 35),
          ),
        ],
      ),
    );
  }

  Widget _trendingCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: AppColors.pinkAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.spa),
          ),
          const SizedBox(width: 10),
          const Expanded(child: Text("Meditation\n12h 32m in total")),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Text(
                    "Last week",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward_ios, size: 12),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: List.generate(7, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      children: [
                        Container(
                          height: 6,
                          width: 6,
                          decoration: BoxDecoration(
                            color: index == 4
                                ? AppColors.primaryPurple
                                : Colors.grey.shade300,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ["S", "M", "T", "W", "T", "F", "S"][index],
                          style: TextStyle(
                            fontSize: 8,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HalfBorderPainter extends CustomPainter {
  final Color leftColor;
  final Color rightColor;
  final double borderWidth;

  HalfBorderPainter({
    required this.leftColor,
    required this.rightColor,
    required this.borderWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) + borderWidth;

    final paintLeft = Paint()
      ..color = leftColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth
      ..strokeCap = StrokeCap.round;

    final paintRight = Paint()
      ..color = rightColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi / 2,
      math.pi,
      false,
      paintLeft,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi,
      false,
      paintRight,
    );
  }

  @override
  bool shouldRepaint(HalfBorderPainter oldDelegate) =>
      oldDelegate.leftColor != leftColor ||
      oldDelegate.rightColor != rightColor ||
      oldDelegate.borderWidth != borderWidth;
}
