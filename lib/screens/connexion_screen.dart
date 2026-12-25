import 'package:material_ui/material_ui.dart';
import '../services/auth_service.dart';
import 'accueil_screen.dart';

const Color _bleu = Color(0xFF1D4ED8);

class ConnexionScreen extends StatefulWidget {
  const ConnexionScreen({super.key});

  @override
  State<ConnexionScreen> createState() => _ConnexionScreenState();
}

class _ConnexionScreenState extends State<ConnexionScreen> {
  final TextEditingController nomCtrl = TextEditingController();
  final TextEditingController prenomCtrl = TextEditingController();
  final TextEditingController telCtrl = TextEditingController();
  final TextEditingController mdpCtrl = TextEditingController();

  bool modeInscription = false;
  bool enCours = false;
  bool masquerMdp = true;
  String? erreur;

  @override
  void dispose() {
    nomCtrl.dispose();
    prenomCtrl.dispose();
    telCtrl.dispose();
    mdpCtrl.dispose();
    super.dispose();
  }

  Future<void> _valider() async {
    setState(() {
      enCours = true;
      erreur = null;
    });

    final String tel = telCtrl.text.trim();
    final String mdp = mdpCtrl.text;

    final String? resultat = modeInscription
        ? await AuthService.inscrire(
      nomCtrl.text.trim(),
      prenomCtrl.text.trim(),
      tel,
      mdp,
    )
        : await AuthService.connecter(tel, mdp);

    if (!mounted) return;

    if (resultat == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AccueilScreen()),
      );
    } else {
      setState(() {
        enCours = false;
        erreur = resultat;
      });
    }
  }

  InputDecoration _champ(String libelle, {Widget? suffixe}) {
    return InputDecoration(
      labelText: libelle,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      suffixIcon: suffixe,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/accueil.jpg',
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (context, erreur, trace) => Container(
                        height: 220,
                        color: const Color(0xFFD6E0F5),
                        child: const Icon(
                          Icons.build_circle,
                          size: 72,
                          color: _bleu,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Tech world',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Dépannage et services informatiques\nAbomey et Bohicon',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Color(0xFF475A7A),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    modeInscription ? 'Créer un compte' : 'Connexion',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (modeInscription) ...[
                    TextField(controller: nomCtrl, decoration: _champ('Nom')),
                    const SizedBox(height: 20),
                    TextField(
                      controller: prenomCtrl,
                      decoration: _champ('Prénom'),
                    ),
                    const SizedBox(height: 20),
                  ],
                  TextField(
                    controller: telCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: _champ('Téléphone (ex : 22901XXXXXXXX)'),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: mdpCtrl,
                    obscureText: masquerMdp,
                    decoration: _champ(
                      'Mot de passe (6 caractères minimum)',
                      suffixe: IconButton(
                        tooltip: masquerMdp
                            ? 'Afficher le mot de passe'
                            : 'Masquer le mot de passe',
                        icon: Icon(
                          masquerMdp ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            masquerMdp = !masquerMdp;
                          });
                        },
                      ),
                    ),
                  ),
                  if (erreur != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      erreur!,
                      style: const TextStyle(color: Color(0xFFB91C1C)),
                    ),
                  ],
                  const SizedBox(height: 32),
                  SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _bleu,
                        foregroundColor: Colors.white,
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: enCours ? null : _valider,
                      child: enCours
                          ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : Text(
                        modeInscription ? "S'inscrire" : 'Se connecter',
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        modeInscription = !modeInscription;
                        erreur = null;
                      });
                    },
                    child: Text(
                      modeInscription
                          ? "J'ai déjà un compte"
                          : "Pas de compte ? S'inscrire",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}