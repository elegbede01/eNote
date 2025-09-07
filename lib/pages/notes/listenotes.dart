import 'package:flutter/material.dart';
import 'package:enote/modele/database/databaseManager.dart';
import 'package:enote/modele/note.dart';
import 'package:enote/pages/inscription/inscrire.dart';
import 'package:enote/pages/notes/ajouternote.dart';
import 'package:enote/modele/utilisateur.dart';
import 'package:enote/widgets/logout.dart';
//import 'package:enote/pages/notes/listenotes.dart';

class Dashboard extends StatelessWidget {
  final Utilisateur utilisateur;

  const Dashboard({super.key, required this.utilisateur});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bienvenue ${utilisateur.nomUtilisateur}"),
        backgroundColor: const Color.fromARGB(255, 113, 182, 239),
        automaticallyImplyLeading: true,
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              "Bonjour ${utilisateur.prenom} ${utilisateur.nom},\nVous êtes connecté ✅",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
            ),
            SizedBox(height: 400, child: ListeNotes()),
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text("Se déconnecter"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LogoutDialog(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      drawer: SizedBox(
        child: SizedBox(
          width: 280.0,
          child: Drawer(
            backgroundColor: const Color.fromARGB(255, 113, 182, 239),
            child: ListView(
              //tous les elements de notre
              children: [
                UserAccountsDrawerHeader(
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: AssetImage(
                      "assets/images/pexels-shkrabaanthony-5862269.jpg",
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 102, 14, 58),
                  ),
                  accountName: Text("${utilisateur.prenom} ${utilisateur.nom}"),
                  accountEmail: Text(utilisateur.email),
                ),
                Divider(), // separation
                ListTile(
                  title: Text("Gérer les utilisateurs"),
                  leading: Icon(Icons.group),
                  onTap: () {
                    //onIndexChanged(0);
                    //Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Inscription(),
                      ), //route vers accueil
                    );
                  },
                ),
                Divider(),
                ExpansionTile(
                  title: Text("Gérer les notes"),
                  leading: Icon(Icons.note),
                  children: [
                    ListTile(
                      title: Text("Ajouter une note"),
                      leading: Icon(Icons.note_add),
                      onTap: () {
                        //onIndexChanged(0);
                        //Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AjouteNote(),
                          ), //route vers accueil
                        );
                      },
                    ),
                    ListTile(
                      title: Text("Liste des notes"),
                      leading: Icon(Icons.note),
                      onTap: () {
                        //onIndexChanged(0);
                        //Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ListeNotes(),
                          ), //route vers accueil
                        );
                      },
                    ),
                  ],
                ),
                ListTile(
                  title: Text("Déconnexion"),
                  leading: Icon(Icons.logout),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LogoutDialog(),
                      ), //route vers accueil
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ListeNotes extends StatefulWidget {
  const ListeNotes({super.key});

  @override
  State<ListeNotes> createState() => _ListeNotesState();
}

class _ListeNotesState extends State<ListeNotes> {
  late Future<List<Note>> _listeNotes;
  @override
  void initState() {
    super.initState();
    _rafraichirListe();
  }

  void _rafraichirListe() {
    setState(() {
      _listeNotes = DatabaseManager.getAllNotes();
    });
  }

  void refresh() => _rafraichirListe();

  //Affiche boite de dialogue pour conifirmation avant suppression
  void _supprimerNote(int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.blue,
          title: Text("Confirmation!"),
          content: Text("Voulez-vous vraiment supprimer cette note?"),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, // ✅ fond blanc
                foregroundColor: Colors.black, // texte noir
                side: const BorderSide(color: Colors.grey), // bordure grise
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                await DatabaseManager.deleteNote(id);
                Navigator.pop(context); //ferme la boite
                _rafraichirListe(); // rafraichir la liste

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Note supprimée!🗑️")));
              },
              child: Text("Supprimer"),
            ),
          ],
        );
      },
    );
  }

  // Affiche la boîte de dialogue pour modification
  void _modifierNote(Note Note) {
    final _formKey = GlobalKey<FormState>();
    String titre = Note.titre;
    //String date = Note.date;
    String noteTexte = Note.noteTexte;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.blue,
          title: Text("Modifier la note"),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    initialValue: titre,
                    decoration: InputDecoration(labelText: "Titre de la note"),
                    validator: (value) {
                      if (value == null || value.isEmpty) return "Titre requis";
                      return null;
                    },
                    onChanged: (value) => titre = value,
                  ),
                  TextFormField(
                    initialValue: noteTexte,
                    decoration: InputDecoration(labelText: "Contenu"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Contenu requis";
                      }
                      return null;
                    },
                    onChanged: (value) => noteTexte = value,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, //
                foregroundColor: Colors.black, // texte noir
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  Note.titre = titre;
                  Note.noteTexte = noteTexte;

                  await DatabaseManager.updateNote(Note);
                  Navigator.pop(context);
                  _rafraichirListe();
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Note modifiée! ✏️")));
                }
              },
              child: Text("Enregistrer"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Ves notes"),
        backgroundColor: Colors.blue,
        automaticallyImplyLeading: true,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Note>>(
        future: _listeNotes, // les donnees
        builder: (context, snapshot) {
          //pendant le chargement
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final Notes = snapshot.data!;
          //si la table est vide
          if (Notes.isEmpty) {
            return Center(child: Text("Aucune note trouvée!"));
          }
          //sinon affiche la lite
          return ListView.builder(
            itemCount: Notes.length,
            itemBuilder: (context, index) {
              final r = Notes[index];
              return Column(
                children: [
                  //Center(child: Text("Liste des rédacteurs")),
                  Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(r.titre[0].toUpperCase()),
                      ),
                      title: Text("${r.titre} ${r.date}"),
                      //subtitle: Text(r.noteTexte),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          //Text("${r.date}"),
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _modifierNote(r),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _supprimerNote(r.id!),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 8, 147, 246),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AjouteNote()),
          );
          setState(() {
            _rafraichirListe(); // recharge après ajout
          });
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
