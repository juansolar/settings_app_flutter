import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:settings_app/preferences_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadPreferences();
  }

  _loadPreferences() async{
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _darkMode = prefs.getBool(PreferencesKeys.darkMode) ?? false;
      _language = prefs.getString(PreferencesKeys.language) ?? "en";
      _fontSize = prefs.getDouble(PreferencesKeys.fontSize) ?? 16;
    });

  }

  _savePreferences(String key, dynamic value) async{
    
    final prefs = await SharedPreferences.getInstance();

    if(value is bool){
      await prefs.setBool(key, value);
    }else if(value is String){
      await prefs.setString(key, value);
    }else if(value is double){
      await prefs.setDouble(key, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: Text("DarkMode"),
          value: _darkMode, onChanged: (darkMode){
            setState(() => _darkMode = darkMode );
            _savePreferences(PreferencesKeys.darkMode, darkMode);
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
                  setState(() {
                    _language = language;
                  });
                  _savePreferences(PreferencesKeys.language, language);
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
            _savePreferences(PreferencesKeys.fontSize, fontsize);
          }, min: 14, max: 72,)
      ],
    );
  }
}