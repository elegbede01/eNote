class Utilisateur {
  int? id;
  String nomUtilisateur;
  String nom;
  String prenom;
  String email;
  String motdePasse;
  String confirmeMotdePasse;

  Utilisateur({
    required this.id,
    required this.nomUtilisateur,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.motdePasse,
    required this.confirmeMotdePasse,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomUtilisateur': nomUtilisateur,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'motdePasse': motdePasse,
      'confirmeMotdePasse': confirmeMotdePasse,
    };
  }

  // METHODE fromMap
  factory Utilisateur.fromMap(Map<String, dynamic> map) {
    return Utilisateur(
      id: map['id'],
      nomUtilisateur: map['nomUtilisateur'],
      nom: map['nom'],
      prenom: map['prenom'],
      email: map['email'],
      motdePasse: map['motdePasse'],
      confirmeMotdePasse: map['confirmeMotdePasse'],
    );
  }
}
