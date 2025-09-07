import 'package:flutter/material.dart';
import 'package:enote/modele/database/databaseManager.dart';
import 'package:enote/pages/inscription/inputinscription.dart';
import 'package:enote/pages/connexion/connecter.dart';
import 'package:enote/modele/utilisateur.dart';

class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  final _formKey = GlobalKey<FormState>();

  // final GlobalKey<ListeUtilisateursState> _listeKey =
  //     GlobalKey<_ListeUtilisateursState>();

  //controlleurs
  final TextEditingController _nomUtilisateurController =
      TextEditingController();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _motdePasseController = TextEditingController();
  final TextEditingController _confirmeMotdePasseController =
      TextEditingController();

  void _ajouterUtilisateur() async {
    if (_formKey.currentState!.validate()) {
      bool existe = await DatabaseManager.existeUtilisateur(
        _emailController.text.trim(),
      );
      if (existe) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "⚠️ Cet email est déjà enregistré, cet utilisateur existe déjà.",
            ),
          ),
        );
        return; //stop insertion
      }
      try {
        Utilisateur nouvelUtilisateur = Utilisateur(
          id: null,
          nomUtilisateur: _nomUtilisateurController.text,
          nom: _nomController.text,
          prenom: _prenomController.text,
          email: _emailController.text,
          motdePasse: _motdePasseController.text,
          confirmeMotdePasse: _confirmeMotdePasseController.text,
        );
        await DatabaseManager.insertUtilisateur(nouvelUtilisateur);
        // Vide les champ
        _nomUtilisateurController.clear();
        _nomController.clear();
        _prenomController.clear();
        _emailController.clear();
        _motdePasseController.clear();
        _confirmeMotdePasseController.clear();

        //_listeKey.currentState?.refresh();
        //Affiche le Snackbar si le formulaire est valide
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Utilisateur ajouté avec succès ✅"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
        // ➤ Après un court délai, naviguer vers la page Connexion
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Connexion()),
          );
        });

        setState(() {}); // Rafraichir la page
        //rafraichir directement
        //_formKey.currentState?.refresh();
      } catch (e) {
        print("Erreur insertion $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur: $e"),
            backgroundColor: Colors.red,
          ), // on be bouge pas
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
        title: const Text('Inscription/Gestion des utilisateurs.'),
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
                      "S'inscrire",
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
                    label: "Nom",
                    hint: "Veuillez saisir votre nom",
                    controller: _nomController,
                    keyboardType: TextInputType.name,
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? "Champ obligatoire: veuillez remplir votre nom "
                        : null,
                  ),
                  Input(
                    label: "Prénom",
                    hint: "Veuillez saisir le prénom",
                    controller: _prenomController,
                    keyboardType: TextInputType.name,
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? "Champ obligatoire: veuillez remplir votre prénom "
                        : null,
                  ),
                  Input(
                    label: "Email",
                    hint: "Veuillez saisir votre adresse email",
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(
                      Icons.email,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return "Champ obligatoire: veuillez remplir votre adresse email";
                        // ignore: dead_code
                        final email = v?.trim();
                        final ok = RegExp(
                          r'^[^@]+@[^@]+\.[^@]+$',
                        ).hasMatch(email!);
                        return ok ? null : "Email invalide";
                      }
                      return null;
                    },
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
                  Input(
                    label: "Confirmer mot de passe",
                    hint: "Veuillez confirmer votre mot de passe",
                    controller: _confirmeMotdePasseController,
                    obscureText: true,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: const Icon(
                      Icons.lock_clock_outlined,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    suffixIcon: const Icon(
                      Icons.visibility_off,
                      color: Color.fromARGB(255, 8, 147, 246),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return "Veuillez confirmer votre mot de passe";
                      }
                      if (v != _motdePasseController.text) {
                        return "❌ Les mots de passe ne correspondent pas";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _ajouterUtilisateur,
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
                      //onPressed: _ajouterUtilisateur,
                      //hild: const Text("Ajouter un utilisateur"),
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
