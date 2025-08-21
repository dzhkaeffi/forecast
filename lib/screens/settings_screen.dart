import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../providers/theme_provider.dart';
import '../theme/app_colors.dart';
import 'package:forecast_applicaton/l10n/app_localizations.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _cityController;

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsProvider>();
    _cityController = TextEditingController(text: settings.city);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final theme = context.watch<ThemeProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final subTextColor = isDark ? AppColors.darkSubText : AppColors.lightSubText;

    return Scaffold(
      appBar: AppBar(title: Text(loc.settings)),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [AppColors.darkBackgroundTop, AppColors.darkBackgroundBottom]
                : [AppColors.lightBackgroundTop, AppColors.lightBackgroundBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _cityController,
                      decoration: InputDecoration(
                        labelText: loc.city,
                        prefixIcon: const Icon(Icons.location_city),
                        labelStyle: TextStyle(color: subTextColor),
                      ),
                      style: TextStyle(color: textColor),
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) async {
                        await settings.setCity(_cityController.text);
                        if (!mounted) return;
                        Navigator.pop(context, true);
                      },
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          await settings.setCity(_cityController.text);
                          if (!mounted) return;
                          Navigator.pop(context, true);
                        },
                        icon: const Icon(Icons.save),
                        label: Text(loc.saveCity),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: SwitchListTile(
                title: Text(loc.darkTheme, style: TextStyle(color: textColor)),
                value: theme.isDark,
                onChanged: (_) => theme.toggleTheme(),
                secondary: const Icon(Icons.brightness_6),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(loc.fontSize,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: textColor)),
                    Slider(
                      min: 0.8,
                      max: 1.5,
                      divisions: 7,
                      label: theme.fontScale.toStringAsFixed(1),
                      value: theme.fontScale,
                      onChanged: (value) => theme.setFontScale(value),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(loc.language,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: textColor)),
                    const SizedBox(height: 12),
                    DropdownButton<Locale>(
                      value: settings.locale,
                      underline: const SizedBox(),
                      dropdownColor: cardColor,
                      iconEnabledColor: textColor,
                      items: const [
                        DropdownMenuItem(value: Locale('en'), child: Text("English")),
                        DropdownMenuItem(value: Locale('ru'), child: Text("Русский")),
                        DropdownMenuItem(value: Locale('et'), child: Text("Eesti")),
                      ],
                      onChanged: (locale) {
                        if (locale != null) {
                          settings.setLocale(locale);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
