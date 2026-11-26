import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CalleyLogo extends StatelessWidget {
  final double size;
  final bool showTagline;

  const CalleyLogo({
    super.key,
    this.size = 56,
    this.showTagline = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size * 0.22),
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(size * 0.22),
                child: Image.asset(
                  'assets/images/calley_logo.png',
                  width: size,
                  height: size,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: colors.primary,
                    child: Icon(Icons.phone_in_talk, color: Colors.white, size: size * 0.5),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'CALLEY',
              style: AppTextStyles.displayLarge(colors.textPrimary).copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        if (showTagline) ...[
          const SizedBox(height: 6),
          Text(
            'Automatic Call Dialer',
            style: AppTextStyles.bodySmall(colors.primary).copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ],
    );
  }
}
