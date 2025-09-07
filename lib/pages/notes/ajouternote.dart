import 'package:enote/pages/notes/listenotes.dart';
import 'package:flutter/material.dart';
import 'package:enote/modele/database/databaseManager.dart';
//import 'package:enote/pages/AjouteNote/inputAjouteNote.dart';
import 'package:enote/widgets/input.dart';
//import 'package:enote/pages/notes/ajouternote.dart';
import 'package:enote/modele/note.dart';
//import 'package:enote/pages/inscription/inscrire.dart';
//import 'package:enote/pages/accueil.dart';
import 'package:enote/widgets/dateinput.dart';
//import 'package:enote/modele/Note.dart';

class AjouteNote extends StatefulWidget {
  const AjouteNote({super.key});

  @override
  State<AjouteNote> createState() => _AjouteNoteState();
}

class _AjouteNoteState extends State<AjouteNote> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  //controlleurs
  final TextEditingController _titreController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _noteTexteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    //valeur par defaut
    if (_dateController.text.isEmpty) {
      _dateController.text = DateTime.now().toIso8601String();
    }
  }

  @override
  void dispose() {
    _titreController.dispose();
    _dateController.dispose();
    _noteTexteController.dispose();
    super.dispose();
  }

  // ignore: non_constant_identifier_names
  Future<void> _AjouterNote() async {
    if (_formKey.currentState!.validate()) {
      try {
        //passer la date
        DateTime date;
        final dateString = _dateController.text;
        date = DateTime.tryParse(dateString) ?? DateTime.now();

        final Note nouvelNote = Note(
          titre: _titreController.text.trim(),
          date: date,
          noteTexte: _noteTexteController.text.trim(),
        );
        await DatabaseManager.insertNote(nouvelNote);
        // Vide les champ
        _titreController.clear();
        _dateController.text = DateTime.now().toIso8601String();
        _noteTexteController.clear();

        //Affiche le Snackbar si le formulaire est valide
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(" Note ajoutée avec succès ✅"),
            backgroundColor: Colors.green,
            //duration: Duration(seconds: 3),
          ),
        );
        //Redirection vers mes notes
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ListeNotes()),
        );
        setState(() {}); // Rafraichir la page
        //gestion des erreurs
      } catch (e) {
        print("Erreur insertion $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur lors de l'enregistrement: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 8, 147, 246),
        title: const Text('AjouteNote/Gestion des Notes.'),
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: const Text(
                      "Ajouter une note",
                      style: TextStyle(
                        color: Color.fromARGB(255, 8, 147, 246),
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Input(
                    label: "Titre de la note",
                    hint: "Veuillez saisir le titre de la note",
                    controller: _titreController,
                    keyboardType: TextInputType.text,
                    prefixIcon: const Icon(
                      Icons.title,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? "Champ obligatoire: veuillez saisir le titre de votre note"
                        : null,
                  ),
                  DateInput(controller: _dateController),
                  Input(
                    label: "Contenu",
                    hint: "Ecrivez votre note ici",
                    controller: _noteTexteController,
                    maxlines: 5,
                    keyboardType: TextInputType.multiline,
                    prefixIcon: const Icon(
                      Icons.note,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? "Champ obligatoire: veuillez saisir votre note "
                        : null,
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _AjouterNote,
                      icon: const Icon(Icons.save),
                      label: const Text("Enregistrer"),
                      style: ElevatedButton.styleFrom(
                        //fixedSize: Size(250, 60),
                        backgroundColor: const Color.fromARGB(255, 8, 147, 246),
                        foregroundColor: Colors.white,
                      ),

                      //style: ElevatedButton.styleFrom(
                      /// backgroundColor: Colors.green,
                      // foregroundColor: Colors.white,
                      //onPressed: _AjouterNote,
                      //hild: const Text("Ajouter un Note"),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 30, thickness: 1),
            SizedBox(
              height: 400, //appel direct de la classe Listedesredacters
              //child: ListeNotes(key: _listeKey),
              //child: ListeNotes(), ///
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 8, 147, 246),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ListeNotes()),
          );
          setState(() {});
        },
        child: const Icon(Icons.looks, color: Colors.white),
      ),
    );
  }
}
