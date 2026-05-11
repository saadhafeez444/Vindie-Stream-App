// import 'package:flutter/material.dart';
//
// class CustomActionButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   final String? iconAssetPath;
//   final Color backgroundColor;
//   final double? width;
//   final double? height;
//   final Color textColor;
//   final double? fontSize;
//
//   const CustomActionButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//     this.iconAssetPath,
//     this.backgroundColor = const Color(0xff7379BA),
//     this.width,
//     this.height,
//     this.fontSize,
//     this.textColor = Colors.white,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final defaultWidth = MediaQuery.of(context).size.width * 0.9;
//     final defaultHeight = 61.0;
//
//     return Container(
//       width: width ?? defaultWidth,
//       height: height ?? defaultHeight,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           elevation: 0,
//           backgroundColor: backgroundColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (iconAssetPath != null) ...[
//               Image.asset(iconAssetPath!, width: 24, height: 24),
//               const SizedBox(width: 8),
//             ],
//             Text(
//               text,
//               style: TextStyle(color: textColor,
//                 fontSize: fontSize ?? 16,
//
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

// class CustomActionButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   final String? iconAssetPath;
//   final Color backgroundColor;
//   final double? width;
//   final double? height;
//   final Color textColor;
//   final double? fontSize;
//
//   const CustomActionButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//     this.iconAssetPath,
//     this.backgroundColor = const Color(0xff7379BA),
//     this.width,
//     this.height,
//     this.fontSize,
//     this.textColor = Colors.white,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final defaultWidth = MediaQuery.of(context).size.width * 0.9;
//     final defaultHeight = 61.0;
//
//     return Container(
//       width: width ?? defaultWidth,
//       height: height ?? defaultHeight,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           elevation: 0,
//           backgroundColor: backgroundColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (iconAssetPath != null) ...[
//               Image.asset(iconAssetPath!, width: 24, height: 24),
//               const SizedBox(width: 8),
//             ],
//             Text(
//               text,
//               style: TextStyle(color: textColor,
//                 fontSize: fontSize ?? 16,
//
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CustomActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final String? iconAssetPath;
  final Color backgroundColor;
  final double? width;
  final double? height;
  final Color textColor;
  final double? fontSize;
  final Color? borderColor;
  final double? borderWidth;
  final double borderRadius;

  const CustomActionButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.iconAssetPath,
    this.backgroundColor = const Color(0xff7379BA),
    this.width,
    this.height,
    this.textColor = Colors.white,
    this.fontSize,
    this.borderColor,
    this.borderWidth,
    this.borderRadius = 14.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final defaultWidth = MediaQuery.of(context).size.width * 0.9;
    final defaultHeight = 61.0;

    return Container(
      width: width ?? defaultWidth,
      height: height ?? defaultHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: borderColor != null && borderWidth != null
                ? BorderSide(color: borderColor!, width: borderWidth!)
                : BorderSide.none,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconAssetPath != null) ...[
              Image.asset(iconAssetPath!, width: 24, height: 24),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: fontSize ?? 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

