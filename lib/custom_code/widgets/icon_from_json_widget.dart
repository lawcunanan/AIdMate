// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Import FontAwesome icons

class IconFromJsonWidget extends StatefulWidget {
  const IconFromJsonWidget({
    super.key,
    this.width,
    this.height,
    this.iconName,
    this.color,
  });

  final double? width;
  final double? height;
  final String? iconName;
  final Color? color; // Color parameter

  @override
  State<IconFromJsonWidget> createState() => _IconFromJsonWidgetState();
}

class _IconFromJsonWidgetState extends State<IconFromJsonWidget> {
  final Map<String, IconData> iconMap = {
    "soup_kitchen_outlined": Icons.soup_kitchen_outlined,
    "injured": Icons.personal_injury_outlined,
    "headSideCough": Icons.sick_outlined,
    "bed": Icons.bed_outlined,
    "help": Icons.help,
  };

  final Map<String, IconData> fontAwesomeIconMap = {
    "sadCry": FontAwesomeIcons.sadCry,
    "sadTear": FontAwesomeIcons.sadTear,
    "fa-home": FontAwesomeIcons.home,
    // Add more FontAwesome icons if needed
  };

  @override
  Widget build(BuildContext context) {
    IconData icon;

    // Check if the iconName is a FontAwesome icon, otherwise fallback to Flutter icons
    if (fontAwesomeIconMap.containsKey(widget.iconName)) {
      icon = fontAwesomeIconMap[widget.iconName ?? "fa-home"]!;
    } else {
      icon = iconMap[widget.iconName ?? "help"] ?? Icons.help;
    }

    return Icon(
      icon,
      size: widget.width ?? 24.0,
      color: widget.color ?? Color(0xFFFF5963),
    );
  }
}
