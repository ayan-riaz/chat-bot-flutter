import 'package:chat_bot_app/my_bot.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main()async {
   await dotenv.load(fileName: ".env");
     
print("DEBUG API KEY: ${dotenv.env['API_KEY']}");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Chat Bot',
      home: ChatScreen(),
    );
  }
}
