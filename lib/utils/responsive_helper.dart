import 'package:flutter/material.dart';

class ResponsiveHelper {
  final BuildContext context;

  ResponsiveHelper(this.context);

  // Get screen dimensions
  Size get screenSize => MediaQuery.of(context).size;
  double get width => screenSize.width;
  double get height => screenSize.height;

  // Breakpoints
  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 900;
  bool get isDesktop => width >= 900;

  // Percentage-based spacing (as per requirements)
  double get spacing => width * 0.02; // 2% of screen width
  double get spacingSmall => width * 0.01; // 1%
  double get spacingLarge => width * 0.04; // 4%
  double get spacingXL => width * 0.06; // 6%

  // Percentage-based padding
  double get paddingHorizontal => width * 0.04; // 4%
  double get paddingVertical => height * 0.02; // 2%
  double get padding => width * 0.04; // 4%

  // Card dimensions based on screen width
  double get cardWidth => width * 0.42; // 42% for mobile 2-column grid
  double get cardWidthTablet => width * 0.28; // 28% for 3-column
  double get cardWidthDesktop => width * 0.22; // 22% for 4-column

  // Responsive font sizes (percentage-based)
  double get h1 => width * 0.064; // ~24px on 375px screen
  double get h2 => width * 0.053; // ~20px on 375px screen
  double get h3 => width * 0.048; // ~18px on 375px screen
  double get body => width * 0.037; // ~14px on 375px screen
  double get small => width * 0.032; // ~12px on 375px screen

  // Clamped font sizes (ensure readability)
  double get h1Clamped => h1.clamp(20.0, 36.0);
  double get h2Clamped => h2.clamp(18.0, 28.0);
  double get h3Clamped => h3.clamp(16.0, 24.0);
  double get bodyClamped => body.clamp(12.0, 18.0);
  double get smallClamped => small.clamp(10.0, 14.0);

  // Grid columns
  int get gridColumns {
    if (width < 600) return 2;
    if (width < 900) return 3;
    return 4;
  }

  // Image/card scaling
  double get imageScale => width * 0.8; // 80% of screen width
  double get cardImageHeight => width * 0.4; // 40% of screen width

  // Bottom navbar height
  double get navbarHeight => height * 0.08; // 8% of screen height

  // App bar height
  double get appBarHeight => height * 0.07; // 7% of screen height

  // Responsive value helper
  double widthPercent(double percent) => width * (percent / 100);
  double heightPercent(double percent) => height * (percent / 100);

  // Responsive spacing multiplier
  double sp(double multiplier) => width * 0.02 * multiplier;

  // Responsive widget
  T responsiveWidget<T>({required T mobile, T? tablet, T? desktop}) {
    if (isDesktop) return desktop ?? tablet ?? mobile;
    if (isTablet) return tablet ?? mobile;
    return mobile;
  }

  // Responsive value
  double responsiveValue({
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop) return desktop ?? tablet ?? mobile;
    if (isTablet) return tablet ?? mobile;
    return mobile;
  }
}

// Extension for easy access
extension ResponsiveExtension on BuildContext {
  ResponsiveHelper get r => ResponsiveHelper(this);

  // Quick access to common values
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // Screen size checks
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 900;
  bool get isDesktop => screenWidth >= 900;

  // Percentage helpers
  double wp(double percent) => screenWidth * (percent / 100);
  double hp(double percent) => screenHeight * (percent / 100);
}

// Responsive builder widget
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, BoxConstraints constraints)
  builder;

  const ResponsiveBuilder({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return builder(context, constraints);
      },
    );
  }
}

// Auto-responsive text that prevents overflow
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final bool autoSize;

  const ResponsiveText(
    this.text, {
    Key? key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.autoSize = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (autoSize) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        alignment: textAlign == TextAlign.center
            ? Alignment.center
            : Alignment.centerLeft,
        child: Text(
          text,
          style: style,
          textAlign: textAlign,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }

    return Text(
      text,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }
}

// Responsive padding widget
class RPadding extends StatelessWidget {
  final Widget child;
  final double? all;
  final double? horizontal;
  final double? vertical;
  final double? left;
  final double? right;
  final double? top;
  final double? bottom;

  const RPadding({
    Key? key,
    required this.child,
    this.all,
    this.horizontal,
    this.vertical,
    this.left,
    this.right,
    this.top,
    this.bottom,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final r = context.r;

    return Padding(
      padding: EdgeInsets.only(
        left: left ?? horizontal ?? all ?? r.padding,
        right: right ?? horizontal ?? all ?? r.padding,
        top: top ?? vertical ?? all ?? r.padding,
        bottom: bottom ?? vertical ?? all ?? r.padding,
      ),
      child: child,
    );
  }
}

// Responsive spacing widget
class RSpacing extends StatelessWidget {
  final double? width;
  final double? height;
  final double? multiplier;

  const RSpacing({Key? key, this.width, this.height, this.multiplier})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final r = context.r;
    final mult = multiplier ?? 1.0;

    return SizedBox(
      width: width ?? (r.spacing * mult),
      height: height ?? (r.spacing * mult),
    );
  }
}
