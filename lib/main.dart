import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/auth/login.dart';
import 'package:todo/auth/register.dart';
import 'package:todo/homepage.dart';
import 'package:todo/provide/provide.dart';
import 'package:todo/provide/themeprovide.dart';
import 'package:todo/provide/userprovide.dart';
import 'package:todo/themes/apptheme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
 Future <void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => Userprovide()),
      ChangeNotifierProvider(create: (_) => TasksProvider()),
      ChangeNotifierProvider(create: (_) => Themeprovide()),
    ],
    child: const Todo()));
}

class Todo extends StatelessWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    Themeprovide themeProvider = Provider.of<Themeprovide>(context);
    return MaterialApp(
         
      debugShowCheckedModeBanner: false,
      theme: Apptheme().themelight,
      darkTheme: Apptheme().themedark,
      themeMode: themeProvider.themeMode,
      routes: {
          RegisterScreen.registerScreenRoute: (context) => const RegisterScreen(),
          LoginScreen.loginScreenRoute: (context) => const LoginScreen(),
          Homepage.homepageRoute: (context) => const Homepage(),
      },
      initialRoute: LoginScreen.loginScreenRoute,
   localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: Locale(themeProvider.language),
    );
  }
}