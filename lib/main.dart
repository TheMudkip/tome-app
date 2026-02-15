import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/tome_theme.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/bloc/character/character_bloc.dart';
import 'data/repositories/character_repository.dart';
import 'data/repositories/content_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(const TomeApp());
}

class TomeApp extends StatelessWidget {
  const TomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => CharacterRepository()),
        RepositoryProvider(create: (_) => ContentRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => CharacterBloc(
              characterRepository: context.read<CharacterRepository>(),
            ),
          ),
        ],
        child: MaterialApp(
          title: 'Tome',
          debugShowCheckedModeBanner: false,
          theme: TomeTheme.lightTheme,
          darkTheme: TomeTheme.darkTheme,
          themeMode: ThemeMode.system,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
