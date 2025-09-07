import 'package:enote/pages/connexion/connecter.dart';
import 'package:flutter/material.dart';
import 'package:enote/pages/inscription/inscrire.dart';

/// ---- PAGE CONTENEUR (Scaffold + AppBar + Drawer + BottomNavigationBar) ----
class PageAccueil extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onIndexChanged;
  const PageAccueil({
    super.key,
    required this.currentIndex,
    required this.onIndexChanged,
  });

  @override
  Widget build(BuildContext context) {
    final pages = const [_HomeTab(), _MagazineTab(), _ProfilTab()];
    //var image = Image.asset("assets/images/redacteur0.jpeg");
    //var _currentIndex;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 113, 182, 239),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 8, 147, 246),
        title: const Text("eNote"),
        centerTitle: true,
        //titleTextStyle: TextStyle(color: Colors.white),
        elevation: 4.0,
      ),

      body: Center(
        child: Column(
          children: [
            pages[currentIndex],
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/logoenote01.png'),
                  fit: BoxFit.cover,
                ),
                //color: Color.fromARGB(255, 10, 87, 219),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///accueil
class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          Image(
            image: AssetImage('assets/images/logoenote01.png'),
            width: 200,
            height: 390,
            fit: BoxFit.cover,
          ),
          PartieButton(),
        ],
      ),
    );
  }
}

//Magazine
class _MagazineTab extends StatelessWidget {
  const _MagazineTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Page Magazine", style: TextStyle(fontSize: 22.0)),
    );
  }
}

//Profil
class _ProfilTab extends StatelessWidget {
  const _ProfilTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Page Profil", style: TextStyle(fontSize: 22.0)),
    );
  }
}

class PartieButton extends StatelessWidget {
  const PartieButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          //Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.black,
              fixedSize: const Size(200, 50),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Inscription(),
                ), //route vers accueil
              );
            },
            child: const Text("S'inscrire"),
          ),
          Divider(
            height: 20,
            thickness: 1,
            color: const Color.fromARGB(255, 113, 182, 239),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              fixedSize: const Size(200, 50),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Connexion(),
                ), //route vers accueil
              );
            },
            child: const Text("Connexion"),
          ),
        ],
      ),
    );
  }
}
