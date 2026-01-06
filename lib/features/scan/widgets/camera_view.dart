import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';

class CameraView extends StatefulWidget {
  final bool isScanning;
  final Function(String) onObjectDetected;

  const CameraView({
    super.key,
    required this.isScanning,
    required this.onObjectDetected,
  });

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _colorAnimation = ColorTween(
      begin: AppColors.primary.withOpacity(0.5),
      end: AppColors.accent.withOpacity(0.8),
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Camera preview placeholder
        Container(
          color: AppColors.surface,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.camera_alt,
                  size: AppDimensions.iconSizeXLarge,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                Text(
                  'Kamera Preview',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                Text(
                  'Fitur kamera akan diintegrasikan dengan ML model',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),

        // Scanning overlay
        if (widget.isScanning)
          Container(
            color: Colors.black.withOpacity(0.3),
            child: Center(
              child: AnimatedBuilder(
                animation: _colorAnimation,
                builder: (context, child) {
                  return Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _colorAnimation.value!,
                        width: 4,
                      ),
                      borderRadius:
                          BorderRadius.circular(AppDimensions.borderRadius),
                    ),
                    child: CustomPaint(
                      painter: _ScanningCornersPainter(_colorAnimation.value!),
                    ),
                  );
                },
              ),
            ),
          ),

        // Guide text
        Positioned(
          top: AppDimensions.paddingLarge,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingDefault),
            color: Colors.black.withOpacity(0.5),
            child: Text(
              'Arahkan kamera ke objek sejarah Monas',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

class _ScanningCornersPainter extends CustomPainter {
  final Color color;

  _ScanningCornersPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final cornerLength = 20.0;

    // Top left corner
    canvas.drawLine(
      const Offset(0, 0),
      Offset(cornerLength, 0),
      paint,
    );
    canvas.drawLine(
      const Offset(0, 0),
      Offset(0, cornerLength),
      paint,
    );

    // Top right corner
    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width - cornerLength, 0),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width, cornerLength),
      paint,
    );

    // Bottom left corner
    canvas.drawLine(
      Offset(0, size.height),
      Offset(cornerLength, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height),
      Offset(0, size.height - cornerLength),
      paint,
    );

    // Bottom right corner
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width - cornerLength, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width, size.height - cornerLength),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
