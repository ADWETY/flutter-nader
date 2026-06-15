import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

@immutable
class CameraCaptureState {
  const CameraCaptureState({
    this.isInitializing = true,
    this.permissionDenied = false,
    this.capturedImagePath,
    this.errorMessage,
    this.controller,
    this.isAutoProcessing = false,
  });

  final bool isInitializing;
  final bool permissionDenied;
  final String? capturedImagePath;
  final String? errorMessage;
  final CameraController? controller;
  final bool isAutoProcessing;

  CameraCaptureState copyWith({
    bool? isInitializing,
    bool? permissionDenied,
    String? capturedImagePath,
    String? errorMessage,
    CameraController? controller,
    bool? isAutoProcessing,
    bool clearCapture = false,
    bool clearError = false,
  }) {
    return CameraCaptureState(
      isInitializing: isInitializing ?? this.isInitializing,
      permissionDenied: permissionDenied ?? this.permissionDenied,
      capturedImagePath:
          clearCapture ? null : capturedImagePath ?? this.capturedImagePath,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      controller: controller ?? this.controller,
      isAutoProcessing: isAutoProcessing ?? this.isAutoProcessing,
    );
  }
}

class CameraCaptureNotifier extends StateNotifier<CameraCaptureState> {
  CameraCaptureNotifier() : super(const CameraCaptureState());

  Future<void> initializeCamera() async {
    state = state.copyWith(isInitializing: true, clearError: true);
    
    try {
      final status = await Permission.camera.request();
      if (status.isDenied || status.isPermanentlyDenied) {
        state = state.copyWith(
          isInitializing: false,
          permissionDenied: true,
          errorMessage: 'Camera permission denied',
        );
        return;
      }

      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        state = state.copyWith(
          isInitializing: false,
          errorMessage: 'No cameras found',
        );
        return;
      }

      final controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await controller.initialize();
      
      state = state.copyWith(
        isInitializing: false,
        controller: controller,
      );
    } catch (e) {
      state = state.copyWith(
        isInitializing: false,
        errorMessage: 'Init failed: $e',
      );
    }
  }

  /// التقاط الصورة يدوياً أو آلياً عند اكتشاف الكود
  Future<String?> captureImage() async {
    if (state.controller == null || !state.controller!.value.isInitialized || state.isAutoProcessing) {
      return null;
    }

    try {
      state = state.copyWith(isAutoProcessing: true);
      final XFile file = await state.controller!.takePicture();
      state = state.copyWith(capturedImagePath: file.path, isAutoProcessing: false);
      return file.path;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Capture failed', isAutoProcessing: false);
      return null;
    }
  }

  @override
  void dispose() {
    state.controller?.dispose();
    super.dispose();
  }
}

final StateNotifierProvider<CameraCaptureNotifier, CameraCaptureState>
    cameraCaptureProvider =
    StateNotifierProvider<CameraCaptureNotifier, CameraCaptureState>(
  (Ref ref) => CameraCaptureNotifier(),
);
