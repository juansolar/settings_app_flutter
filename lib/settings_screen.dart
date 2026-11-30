import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool _darkMode = false;
  String _language = "en";
  double _fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: Text("DarkMode"),
          value: _darkMode, onChanged: (darkMode){
            setState(() => _darkMode = darkMode );
          }),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButtonFormField(
              value: _language,
              items: [
                DropdownMenuItem(value: "en", child: Text("English"),),
                DropdownMenuItem(value: "es", child: Text("Spanish"),),
                DropdownMenuItem(value: "ch", child: Text("Chinese"),)
              ], onChanged: (language){
                if(language != null){
                  _language = language;
                }
              },
              decoration: InputDecoration(label: Text("Language:")),
            ),
          ),
          SizedBox(height: 24,),
          Text("Tamaño de la fuentes ${_fontSize.toStringAsFixed(0)}"),
          Slider(value: _fontSize, onChanged: (fontsize){
            setState(() {
              _fontSize = fontsize;
            });
          }, min: 14, max: 72,)
      ],
    );
  }
}