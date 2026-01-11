import 'dart:math';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_styles.dart';

class SebhaWedgit extends StatefulWidget {
  const SebhaWedgit({super.key});

  @override
  State<SebhaWedgit> createState() => _SebhaWedgitState();
}

class _SebhaWedgitState extends State<SebhaWedgit> with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> rotationAnimation;

  double angle = 0;
  int counter = 1;
  int currentIndex = 0;

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "لا إله إلا الله",
    "الله أكبر",
    "لا حول ولا قوة إلا بالله",
  ];

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 150) // مدة الحركة
    );

    rotationAnimation = Tween<double>(begin: 0, end: pi / 20).animate(controller);
  }

  void onTapSebha() {
    if (controller.isAnimating) return; // ما يضغطش مرتين فى نفس الوقت

    // update counter & azkar
    if (counter < 33) {
      counter++;
    } else {
      counter = 1;
      currentIndex++;
      if (currentIndex >= azkar.length) currentIndex = 0;
    }

    controller.forward(from: 0).then((_) {
      setState(() {
        angle += pi / 20; // بعد نهاية الحركة زوّد الزاوية الأساسية
      });
    });
    setState(() {});
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTapSebha,
        child: AnimatedBuilder(
          animation: controller,
          builder: (_, __) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  angle: angle + rotationAnimation.value,
                  child: Image.asset('assets/images/sebhaBody.png'),
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(azkar[currentIndex],style: AppStyle.bold36White),
                    SizedBox(height: 15),
                    Text('$counter',style: AppStyle.bold36White),
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
