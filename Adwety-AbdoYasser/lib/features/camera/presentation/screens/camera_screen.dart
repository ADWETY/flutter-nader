import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../providers/camera_state_notifier.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CameraScreen extends ConsumerStatefulWidget {
  const CameraScreen({super.key});

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // بدء تهيئة الكاميرا
    Future.microtask(() => ref.read(cameraCaptureProvider.notifier).initializeCamera());
    
    // إعداد حركة خط الليزر
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    
    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(cameraCaptureProvider);
    final notifier = ref.read(cameraCaptureProvider.notifier);

    // استخدام Scaffold مع Stack بسيط في الـ body
    return Scaffold(
      backgroundColor: Colors.black,
      body: _buildBody(state, notifier),
    );
  }

  Widget _buildBody(CameraCaptureState state, CameraCaptureNotifier notifier) {
    // حالة وجود خطأ صريح (مثل رفض الإذن)
    if (state.errorMessage != null) {
      return Container(
        padding: EdgeInsets.all(24.r),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 60),
              SizedBox(height: 16.h),
              Text(
                state.errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: () => notifier.initializeCamera(),
                child: const Text('Try Again'),
              ),
              TextButton(
                onPressed: () => context.pop(),
                child: const Text('Go Back', style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ),
      );
    }

    // الحالة الافتراضية أثناء التحميل أو عرض الكاميرا
    return Stack(
      children: [
        // 1. معاينة الكاميرا
        if (state.controller != null && state.controller!.value.isInitialized)
          Positioned.fill(
            child: AspectRatio(
              aspectRatio: state.controller!.value.aspectRatio,
              child: CameraPreview(state.controller!),
            ),
          )
        else
          const Center(child: CircularProgressIndicator(color: Colors.white)),

        // 2. طبقة التعتيم وإطار المسح
        _buildScannerOverlay(),

        // 3. أزرار التحكم
        _buildControls(notifier),
      ],
    );
  }

  Widget _buildScannerOverlay() {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
        ),
        child: Center(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              // إطار المسح
              Container(
                width: 280.w,
                height: 380.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24, width: 1),
                  borderRadius: BorderRadius.circular(24.r),
                ),
              ),
              // الزوايا الملونة
              _buildCorners(),
              // خط الليزر المتحرك
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _animation.value * 380.h),
                    child: child,
                  );
                },
                child: Container(
                  height: 3.h,
                  width: 250.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.8),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControls(CameraCaptureNotifier notifier) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                ),
                const Spacer(),
                Text(
                  'Scan Prescription',
                  style: AppTextStyles.label.copyWith(color: Colors.white),
                ),
                const Spacer(),
                SizedBox(width: 48.w),
              ],
            ),
          ),
          const Spacer(),
          // زر الالتقاط
          Padding(
            padding: EdgeInsets.only(bottom: 40.h),
            child: GestureDetector(
              onTap: () async {
                final path = await notifier.captureImage();
                if (path != null && mounted) {
                  context.pop(path);
                }
              },
              child: Container(
                height: 75.r,
                width: 75.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                padding: EdgeInsets.all(4.r),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.camera_alt, color: AppColors.primary, size: 32.sp),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCorners() {
    return SizedBox(
      width: 280.w,
      height: 380.h,
      child: Stack(
        children: [
          Positioned(top: 0, left: 0, child: _corner(top: true, left: true)),
          Positioned(top: 0, right: 0, child: _corner(top: true, left: false)),
          Positioned(bottom: 0, left: 0, child: _corner(top: false, left: true)),
          Positioned(bottom: 0, right: 0, child: _corner(top: false, left: false)),
        ],
      ),
    );
  }

  Widget _corner({required bool top, required bool left}) {
    return Container(
      width: 30.w,
      height: 30.h,
      decoration: BoxDecoration(
        border: Border(
          top: top ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
          bottom: !top ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
          left: left ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
          right: !left ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
        ),
      ),
    );
  }
}
