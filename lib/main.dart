import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const films = <Map<String, dynamic>>[
  {
    'titre': 'Inception',
    'annee': 2010,
    'realisateur': 'Christopher Nolan',
    'duree': 148,
    'genre': 'Science-fiction',
    'icone': Icons.rocket_launch,
    'couleur': Colors.indigo,
    'favori': false,
  },
  {
    'titre': 'Interstellar',
    'annee': 2014,
    'realisateur': 'Christopher Nolan',
    'duree': 169,
    'genre': 'Science-fiction',
    'icone': Icons.rocket_launch,
    'couleur': Colors.indigo,
    'favori': false,
  },
  {
    'titre': 'Intouchables',
    'annee': 2011,
    'realisateur': 'O. Nakache & É. Toledano',
    'duree': 112,
    'genre': 'Comédie',
    'icone': Icons.sentiment_very_satisfied,
    'couleur': Colors.orange,
    'favori': false,
  },
  {
    'titre': 'Le Fabuleux Destin d\'Amélie Poulain',
    'annee': 2001,
    'realisateur': 'Jean-Pierre Jeunet',
    'duree': 122,
    'genre': 'Comédie',
    'icone': Icons.sentiment_very_satisfied,
    'couleur': Colors.orange,
    'favori': false,
  },
  {
    'titre': 'Titanic',
    'annee': 1997,
    'realisateur': 'James Cameron',
    'duree': 194,
    'genre': 'Drame',
    'icone': Icons.theater_comedy,
    'couleur': Colors.blueGrey,
    'favori': false,
  },
  {
    'titre': 'Casablanca',
    'annee': 1942,
    'realisateur': 'Michael Curtiz',
    'duree': 102,
    'genre': 'Romance',
    'icone': Icons.favorite,
    'couleur': Colors.purple,
    'favori': false,
  },
  {
    'titre': 'Le Roi Lion',
    'annee': 1994,
    'realisateur': 'R. Allers & R. Minkoff',
    'duree': 88,
    'genre': 'Animation',
    'icone': Icons.animation,
    'couleur': Colors.pink,
    'favori': false,
  },
  {
    'titre': 'Coco',
    'annee': 2017,
    'realisateur': 'Lee Unkrich',
    'duree': 105,
    'genre': 'Animation',
    'icone': Icons.animation,
    'couleur': Colors.pink,
    'favori': false,
  },
  {
    'titre': 'Gladiator',
    'annee': 2000,
    'realisateur': 'Ridley Scott',
    'duree': 155,
    'genre': 'Action',
    'icone': Icons.local_fire_department,
    'couleur': Colors.red,
    'favori': false,
  },
  {
    'titre': 'Le Seigneur des anneaux : la Communauté de l\'anneau',
    'annee': 2001,
    'realisateur': 'Peter Jackson',
    'duree': 178,
    'genre': 'Fantasy',
    'icone': Icons.auto_awesome,
    'couleur': Colors.teal,
    'favori': false,
  },
  {
    'titre': 'Parasite',
    'annee': 2019,
    'realisateur': 'Bong Joon-ho',
    'duree': 132,
    'genre': 'Thriller',
    'icone': Icons.visibility,
    'couleur': Colors.black87,
    'favori': false,
  },
  {
    'titre': 'Jurassic Park',
    'annee': 1993,
    'realisateur': 'Steven Spielberg',
    'duree': 127,
    'genre': 'Aventure',
    'icone': Icons.explore,
    'couleur': Colors.green,
    'favori': false,
  },
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const appBarColor = Color(0xFFD91860);

    return MaterialApp(
      title: 'Film',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFFCF6FF)),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Film'),
          backgroundColor: appBarColor,
          foregroundColor: Colors.black87,
          scrolledUnderElevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: appBarColor,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
        ),
        body: SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: films.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final film = films[index];

              return Card(
                margin: EdgeInsets.zero,
                color: const Color(0xFFF5F0F9),
                elevation: 6,
                shadowColor: Colors.black45,
                child: ListTile(
                  leading: Icon(
                    film['icone'] as IconData,
                    color: film['couleur'] as Color,
                    size: 20,
                  ),
                  title: Text(film['titre'] as String),
                  subtitle: Text('${film['annee']} • ${film['realisateur']}'),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
