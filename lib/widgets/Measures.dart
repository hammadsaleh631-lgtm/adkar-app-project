import 'package:flutter/widgets.dart';

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

class AppRadius {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
}

class AppVerticalSpacing {
  get extraSmall => SizedBox(height: AppSpacing.xs);
  get small => SizedBox(height: AppSpacing.sm);
  get mediam => SizedBox(height: AppSpacing.md);
  get large => SizedBox(height: AppSpacing.lg);
  get xlarge => SizedBox(height: AppSpacing.xl);
}

class AppHorizontalSpacing {
  get extraSmall => SizedBox(height: AppSpacing.xs);
  get small => SizedBox(height: AppSpacing.sm);
  get mediam => SizedBox(height: AppSpacing.md);
  get large => SizedBox(height: AppSpacing.lg);
  get xlarge => SizedBox(height: AppSpacing.xl);
}
