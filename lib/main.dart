import 'package:flutter/material.dart';

void main() => runApp(const DarkFlixApp());

class DarkFlixApp extends StatelessWidget {
  const DarkFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DarkFlix Horror Deluxe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.redAccent,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        fontFamily: 'Poppins',
        inputDecorationTheme: InputDecorationTheme(
          labelStyle: const TextStyle(color: Colors.white70),
          hintStyle: const TextStyle(color: Colors.white54),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.redAccent.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.redAccent.shade200),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.redAccent, width: 2),
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          labelLarge: TextStyle(color: Colors.white),
        ),
      ),
      routes: {
        '/signup': (context) => const SignUpPage(),
        '/home': (context) => const HomePage(),
      },
      home: const SignInPage(),
    );
  }
}

/* ---------------------------
   FAKE AUTH (PENYIMPAN DATA)
--------------------------- */
class FakeAuth {
  static Map<String, dynamic>? _user;
  static final List<Map<String, dynamic>> _users = [];
  static List<String> globalFavorites = [];

  static bool register(String name, String email, String password) {
    if (_users.any((u) => u['email'] == email)) return false;
    _users.add({'name': name, 'email': email, 'password': password});
    return true;
  }

  static bool login(String email, String password) {
    final user = _users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );
    if (user.isNotEmpty) {
      _user = user;
      return true;
    }
    return false;
  }

  static Map<String, dynamic>? get currentUser => _user;
  static void logout() => _user = null;
}

/* ---------------------------
   SIGN IN PAGE
--------------------------- */
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final emailC = TextEditingController();
  final passC = TextEditingController();
  String? error;

  void login() {
    if (FakeAuth.login(emailC.text.trim(), passC.text.trim())) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() => error = "Email atau password salah!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.redAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Icon(Icons.theaters, color: Colors.redAccent, size: 90),
              const SizedBox(height: 20),
              const Center(
                child: Text("DARKFLIX HORROR",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.redAccent)),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: emailC,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email, color: Colors.redAccent),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: passC,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock, color: Colors.redAccent),
                ),
              ),
              if (error != null) ...[
                const SizedBox(height: 10),
                Text(error!, style: const TextStyle(color: Colors.redAccent)),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                child: const Text("MASUK", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/signup'),
                child: const Text("Belum punya akun? Daftar", style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------------------
   SIGN UP PAGE
--------------------------- */
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  String? info;

  void register() {
    final success = FakeAuth.register(nameC.text.trim(), emailC.text.trim(), passC.text.trim());
    setState(() {
      info = success ? "Berhasil daftar! Silakan login." : "Email sudah terdaftar!";
    });
    if (success) Future.delayed(const Duration(seconds: 1), () => Navigator.pop(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar DarkFlix")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Colors.black, Colors.redAccent]),
        ),
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: nameC,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                prefixIcon: Icon(Icons.person, color: Colors.redAccent),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: emailC,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email, color: Colors.redAccent),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passC,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Password",
                prefixIcon: Icon(Icons.lock, color: Colors.redAccent),
              ),
            ),
            const SizedBox(height: 20),
            if (info != null)
              Text(info!, style: TextStyle(color: info!.contains("Berhasil") ? Colors.greenAccent : Colors.redAccent)),
            ElevatedButton(
              onPressed: register,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text("DAFTAR SEKARANG"),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------------------
   HOME PAGE (DENGAN FAVORIT)
--------------------------- */
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  final List<Map<String, String>> movies = [
    {"title": "The Conjuring", "year": "2013"},
    {"title": "Insidious", "year": "2010"},
    {"title": "Hereditary", "year": "2018"},
    {"title": "The Nun", "year": "2018"},
    {"title": "Get Out", "year": "2017"},
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      MoviesPage(movies: movies),
      const FavoritesPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("DarkFlix Horror Deluxe"),
        backgroundColor: Colors.black,
      ),
      drawer: Drawer(
        backgroundColor: Colors.black87,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(FakeAuth.currentUser?['name'] ?? ""),
              accountEmail: Text(FakeAuth.currentUser?['email'] ?? ""),
              decoration: BoxDecoration(color: Colors.redAccent.shade700),
            ),
            ListTile(
              leading: const Icon(Icons.movie, color: Colors.redAccent),
              title: const Text("Daftar Film"),
              onTap: () => setState(() => index = 0),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.redAccent),
              title: const Text("Favorit"),
              onTap: () => setState(() => index = 1),
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.redAccent),
              title: const Text("Profil"),
              onTap: () => setState(() => index = 2),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text("Logout"),
              onTap: () {
                FakeAuth.logout();
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SignInPage()));
              },
            ),
          ],
        ),
      ),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: Colors.redAccent,
        backgroundColor: Colors.black,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: "Film"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorit"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}

/* ---------------------------
   MOVIES PAGE (DENGAN FAVORIT GLOBAL)
--------------------------- */
class MoviesPage extends StatefulWidget {
  final List<Map<String, String>> movies;
  const MoviesPage({super.key, required this.movies});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  String search = "";

  @override
  Widget build(BuildContext context) {
    final filtered = widget.movies
        .where((m) => m["title"]!.toLowerCase().contains(search.toLowerCase()))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: const DecorationImage(
              image: AssetImage("assets/horror_banner.jpg"),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
            ),
          ),
          alignment: Alignment.center,
          child: const Text("REKOMENDASI FILM HORROR",
              style: TextStyle(color: Colors.redAccent, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 20),
        TextField(
          onChanged: (v) => setState(() => search = v),
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: "Cari film...",
            prefixIcon: Icon(Icons.search, color: Colors.redAccent),
          ),
        ),
        const SizedBox(height: 20),
        ...filtered.map((movie) {
          final isFav = FakeAuth.globalFavorites.contains(movie['title']);
          return Card(
            color: Colors.black54,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.movie, color: Colors.redAccent),
              title: Text(movie['title']!, style: const TextStyle(color: Colors.white)),
              subtitle: Text("Tahun: ${movie['year']}", style: const TextStyle(color: Colors.white70)),
              trailing: IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.redAccent : Colors.white70),
                onPressed: () {
                  setState(() {
                    isFav
                        ? FakeAuth.globalFavorites.remove(movie['title'])
                        : FakeAuth.globalFavorites.add(movie['title']!);
                  });
                },
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MovieDetailPage(title: movie['title']!)),
              ),
            ),
          );
        }),
      ],
    );
  }
}

/* ---------------------------
   FAVORITES PAGE (LISTVIEW)
--------------------------- */
class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});
  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    final favs = FakeAuth.globalFavorites;
    return Scaffold(
      body: favs.isEmpty
          ? const Center(child: Text("Belum ada film favorit...", style: TextStyle(color: Colors.white70)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favs.length,
              itemBuilder: (context, i) {
                final title = favs[i];
                return Card(
                  color: Colors.black54,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.favorite, color: Colors.redAccent),
                    title: Text(title, style: const TextStyle(color: Colors.white)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.white70),
                      onPressed: () {
                        setState(() => FakeAuth.globalFavorites.remove(title));
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}

/* ---------------------------
   DETAIL PAGE (STACK)
--------------------------- */
class MovieDetailPage extends StatelessWidget {
  final String title;
  const MovieDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: Colors.black),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Colors.black, Colors.redAccent],
                  begin: Alignment.topCenter, end: Alignment.bottomCenter),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.movie_creation_outlined, size: 90, color: Colors.redAccent),
              const SizedBox(height: 20),
              Text(title,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 24, fontWeight: FontWeight.bold)),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Film horror yang penuh misteri dan ketegangan.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      backgroundColor: Colors.black87,
                      title: const Text("🎬 Memutar Film", style: TextStyle(color: Colors.redAccent)),
                      content: const Text(
                        "Film sedang diputar... (simulasi)",
                        style: TextStyle(color: Colors.white70),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Tutup", style: TextStyle(color: Colors.redAccent)),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text("NONTON SEKARANG"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white70),
                label: const Text("Kembali", style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/* ---------------------------
   PROFILE PAGE (DENGAN WIDGET TAMBAHAN)
--------------------------- */
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FakeAuth.currentUser;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(radius: 40, backgroundColor: Colors.redAccent, child: Icon(Icons.person, size: 50, color: Colors.white)),
          const SizedBox(height: 20),
          Text(user?['name'] ?? "Pengguna", style: const TextStyle(fontSize: 18, color: Colors.redAccent)),
          Text(user?['email'] ?? "-", style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Fitur edit profil masih dalam pengembangan!")),
              );
            },
            icon: const Icon(Icons.edit),
            label: const Text("Edit Profil"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          ),
          const SizedBox(height: 20),
          const Text("DarkFlix Horror v2.0", style: TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ),
    );
  }
}