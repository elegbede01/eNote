//import 'package:enote/pages/notes/ajouternote.dart';
import 'package:enote/pages/notes/listenotes.dart';
import 'package:flutter/material.dart';
import 'package:enote/modele/database/databaseManager.dart';
import 'package:enote/pages/inscription/inputinscription.dart';
import 'package:enote/modele/utilisateur.dart';

//class Connexion UI
class Connexion extends StatefulWidget {
  const Connexion({super.key});

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nomUtilisateurController =
      TextEditingController();
  final TextEditingController _motdePasseController = TextEditingController();

  void _seConnecter() async {
    if (_formKey.currentState!.validate()) {
      String nomUtilisateur = _nomUtilisateurController.text.trim();
      String motdePasse = _motdePasseController.text.trim();

      Utilisateur? utilisateur = await DatabaseManager.authentifierUtilisateur(
        nomUtilisateur,
        motdePasse,
      );
      if (utilisateur != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("✅ Connexion réussie"),
            backgroundColor: Colors.green,
            //duration: Duration(seconds: 2),
          ),
        );
        //Redirection vers mes notes
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Dashboard(utilisateur: utilisateur),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("❌ Nom d’utilisateur ou mot de passe incorrect"),
            backgroundColor: Colors.red,
          ),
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
        title: const Text('Connexion'),
        centerTitle: true,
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
                      "Se connecter",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Input(
                    label: "Nom utilisateur",
                    hint: "Veuillez saisir le nom utilsateur",
                    controller: _nomUtilisateurController,
                    keyboardType: TextInputType.name,
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? "Champ obligatoire: veuillez remplir votre nom utilisateur "
                        : null,
                  ),
                  Input(
                    label: "Mot de passe",
                    hint: "Veuillez saisir votre mot de passe",
                    controller: _motdePasseController,
                    obscureText: true,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    suffixIcon: const Icon(
                      Icons.visibility,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Veuillez entrer un mot de passe";
                      }
                      if (v.length < 6) {
                        return "Le mot de passe doit contenir au moins 6 caracteres.";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _seConnecter,
                      icon: const Icon(Icons.login),
                      label: const Text("Se connecter"),
                      style: ElevatedButton.styleFrom(
                        //fixedSize: Size(250, 60),
                        backgroundColor: const Color.fromARGB(255, 8, 147, 246),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 30, thickness: 1),
            SizedBox(
              height: 400, //appel direct de la classe Listedesredacters
              //child: ListeUtilisateurs(key: _listeKey),
              //child: ListeUtilisateurs(), ///
            ),
          ],
        ),
      ),
    );
  }
}
