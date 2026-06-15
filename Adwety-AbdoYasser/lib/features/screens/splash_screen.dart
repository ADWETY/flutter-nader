import 'dart:async';
import 'package:flutter/material.dart';import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _startAnimation = false;

  @override
  void initState() {
    super.initState();

    // تأخير بسيط لبدء الأنميشن لضمان استقرار الشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _startAnimation = true;
        });
      }
    });

    // الانتقال للصفحة التالية بعد 4 ثوانٍ (مدة مناسبة)
    _timer = Timer(const Duration(seconds: 4), () {
      if (mounted) {
        context.go(AppRoutes.onboarding);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // استخدام ScreenUtilInit للتأكد من التهيئة داخل الصفحة إذا لم تكن موجودة في main
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox(
        width: 1.sw, // استخدام 1.sw (Screen Width) لضمان ملء الشاشة
        height: 1.sh, // استخدام 1.sh (Screen Height)
        child: Stack(
          children: <Widget>[
            // --- الدوائر الخلفية ---
            AnimatedPositioned(
              duration: const Duration(milliseconds: 2000),
              curve: Curves.easeInOut,
              top: _startAnimation ? 60.h : 150.h,
              left: _startAnimation ? -30.w : -100.w,
              child: _blurCircle(size: 200.w, color: AppColors.primarySoft),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 2000),
              curve: Curves.easeInOut,
              bottom: _startAnimation ? 40.h : 120.h,
              right: _startAnimation ? -20.w : -80.w,
              child: _blurCircle(size: 160.w, color: const Color(0x1AB9EBCA)),
            ),

            // --- المحتوى الرئيسي ---
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // 1. أنميشن اللوجو
                  AnimatedScale(
                    scale: _startAnimation ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.elasticOut,
                    child: AnimatedOpacity(
                      opacity: _startAnimation ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 800),
                      child: Container(
                        padding: EdgeInsets.all(34.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(36.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 32,
                              offset: const Offset(0, 16),
                            ),
                          ],
                        ),
                        child: SvgPicture.asset(
                          AppAssets.iconPill,
                          width: 64.w,
                          height: 64.w,
                          // لمنع الشاشة الحمراء إذا كانت الصورة غير موجودة
                          placeholderBuilder: (context) => const SizedBox(width: 64, height: 64),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  // 2. أنميشن كلمة ADWETY تظهر من الأسفل
                  ClipRect(
                    child: Column(
                      children: [
                        AnimatedPadding(
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.easeOutBack,
                          padding: EdgeInsets.only(top: _startAnimation ? 0 : 50.h),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 1000),
                            opacity: _startAnimation ? 1.0 : 0.0,
                            child: Text(
                              'ADWETY',
                              style: AppTextStyles.brand.copyWith(
                                letterSpacing: 4,
                                fontWeight: FontWeight.w900,
                                fontSize: 32.sp,
                              ),
                            ),
                          ),
                        ),
                        // أنميشن السلوجان يظهر بعد الكلمة بقليل
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 1500),
                          opacity: _startAnimation ? 1.0 : 0.0,
                          child: Text(
                            'Your Health is Our Priority',
                            style: AppTextStyles.body.copyWith(
                              letterSpacing: 1.2,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 50.h),

                  // 3. شريط التحميل
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1500),
                    opacity: _startAnimation ? 1.0 : 0.0,
                    child: SizedBox(
                      width: 160.w,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(999.r),
                        child: const LinearProgressIndicator(
                          minHeight: 3,
                          backgroundColor: AppColors.border,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // النص السفلي
            Positioned(
              bottom: 40.h,
              left: 0,
              right: 0,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 1500),
                opacity: _startAnimation ? 0.6 : 0.0,
                child: Center(
                  child: Text(
                    '2026 ADWETY HEALTHCARE INC.',
                    style: AppTextStyles.captionCaps.copyWith(fontSize: 10.sp),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blurCircle({required double size, required Color color}) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}