import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  const supabaseKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  final isConfigured = supabaseUrl.isNotEmpty && supabaseKey.isNotEmpty;

  if (isConfigured) {
    await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseKey);
  }

  runApp(MyApp(isSupabaseConfigured: isConfigured));
}

class MyApp extends StatelessWidget {
  const MyApp({required this.isSupabaseConfigured, super.key});

  final bool isSupabaseConfigured;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nexa-Assist Todos',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: isSupabaseConfigured
          ? const HomePage()
          : const SupabaseSetupPage(),
    );
  }
}

class SupabaseSetupPage extends StatelessWidget {
  const SupabaseSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nexa-Assist Todos')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Supabase is not configured. Run the app with '
            'SUPABASE_URL and SUPABASE_ANON_KEY dart-defines. '
            'See README.md for setup instructions.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Map<String, dynamic>>> _todosFuture;

  @override
  void initState() {
    super.initState();
    _todosFuture = _fetchTodos();
  }

  Future<List<Map<String, dynamic>>> _fetchTodos() {
    return Supabase.instance.client.from('todos').select();
  }

  void _reloadTodos() {
    setState(() {
      _todosFuture = _fetchTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
        actions: [
          IconButton(
            tooltip: 'Refresh todos',
            onPressed: _reloadTodos,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _todosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Could not load todos: ${snapshot.error}'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _reloadTodos,
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            );
          }

          final todos = snapshot.data ?? const <Map<String, dynamic>>[];
          if (todos.isEmpty) {
            return const Center(child: Text('No todos found.'));
          }

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              return ListTile(
                leading: const Icon(Icons.check_box_outline_blank),
                title: Text(todo['name']?.toString() ?? 'Untitled todo'),
              );
            },
          );
        },
      ),
    );
  }
}
