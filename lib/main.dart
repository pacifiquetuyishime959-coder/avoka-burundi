import 'package:flutter/material.dart';
import 'data/avoka_data.dart';

void main() {
  runApp(const AvokaBurundiApp());
}

class AvokaBurundiApp extends StatefulWidget {
  const AvokaBurundiApp({super.key});

  @override
  State<AvokaBurundiApp> createState() => _AvokaBurundiAppState();
}

class _AvokaBurundiAppState extends State<AvokaBurundiApp> {
  bool _isKirundi = false;
  bool _setupDone = false;
  String _profile = 'Débutant';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AVOKA BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFFF57C00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F6F2),
      ),
      home: !_setupDone
          ? AvokaWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onStart: (profile) {
                setState(() {
                  _profile = profile;
                  _setupDone = true;
                });
              },
            )
          : AvokaMainShell(
              isKirundi: _isKirundi,
              profile: _profile,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onResetProfile: () => setState(() => _setupDone = false),
            ),
    );
  }
}

// ============================================================================
// ÉTAPE 1-2 : BIENVENUE, LANGUE & CHOIX DU PROFIL
// ============================================================================
class AvokaWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onStart;

  const AvokaWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onStart,
  });

  @override
  State<AvokaWelcomeScreen> createState() => _AvokaWelcomeScreenState();
}

class _AvokaWelcomeScreenState extends State<AvokaWelcomeScreen> {
  String _selectedProfile = 'Débutant';

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final profiles = [
      {'id': 'Débutant', 'fr': '🌱 Je veux commencer à cultiver l’avocat', 'rn': '🌱 Nshaka gutangura guhinga avoka'},
      {'id': 'Verger', 'fr': '🌳 J’ai déjà des avocatiers', 'rn': '🌳 Ndisanganywe ibiti vy’avoka'},
      {'id': 'Commercial', 'fr': '🧑‍🌾 Producteur commercial / Export', 'rn': '🧑‍🌾 Umuhinzi w’ubudandaji'},
      {'id': 'Famille', 'fr': '🏡 Quelques arbres chez moi', 'rn': '🏡 Ibiti bikeya muhira'},
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF558B2F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.eco, color: Colors.white, size: 32),
                      SizedBox(width: 10),
                      Text(
                        'AVOKA BURUNDI',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn ? '« Tuhinge avoka, duteze imbere ! »' : '« Tuhinge avoka, duteze imbere ! »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    rn
                        ? 'Ishure ryawe rya none ry’indimo y’avoka mu Burundi.'
                        : 'Votre école numérique pour apprendre à planter, entretenir, récolter et commercialiser l’avocat au Burundi.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir ma langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? '2. Ni iki ugamije ?' : '2. Quel est votre objectif ?',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            ...profiles.map((p) {
              final selected = _selectedProfile == p['id'];
              return Card(
                color: selected ? const Color(0xFFE8F5E9) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: selected ? const BorderSide(color: Color(0xFF2E7D32), width: 1.5) : BorderSide.none,
                ),
                child: ListTile(
                  title: Text(rn ? p['rn']! : p['fr']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  trailing: selected ? const Icon(Icons.check_circle, color: Color(0xFF2E7D32)) : null,
                  onTap: () => setState(() => _selectedProfile = p['id']!),
                ),
              );
            }),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura kwiga' : 'Commencer ma formation',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onStart(_selectedProfile),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NAVIGATION PRINCIPALE (5 ONGLETS)
// ============================================================================
class AvokaMainShell extends StatefulWidget {
  final bool isKirundi;
  final String profile;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onResetProfile;

  const AvokaMainShell({
    super.key,
    required this.isKirundi,
    required this.profile,
    required this.onLanguageChanged,
    required this.onResetProfile,
  });

  @override
  State<AvokaMainShell> createState() => _AvokaMainShellState();
}

class _AvokaMainShellState extends State<AvokaMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      LessonsScreen(isKirundi: rn),
      TerrainAndVarietiesScreen(isKirundi: rn),
      OrchardToolsScreen(isKirundi: rn),
      HealthAndNutrientsScreen(isKirundi: rn),
      AvokaQuizScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('AVOKA BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(
              rn ? 'Profil : ${widget.profile}' : 'Profil : ${widget.profile}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: rn ? 'Hindura profil' : 'Changer de profil',
            icon: const Icon(Icons.person_outline),
            onPressed: widget.onResetProfile,
          ),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Ivyigwa' : 'Cours',
          ),
          NavigationDestination(
            icon: const Icon(Icons.landscape_outlined),
            selectedIcon: const Icon(Icons.landscape),
            label: rn ? 'Itongo' : 'Terrain',
          ),
          NavigationDestination(
            icon: const Icon(Icons.calculate_outlined),
            selectedIcon: const Icon(Icons.calculate),
            label: rn ? 'Umurima' : 'Verger',
          ),
          NavigationDestination(
            icon: const Icon(Icons.healing_outlined),
            selectedIcon: const Icon(Icons.healing),
            label: rn ? 'Indwara' : 'Santé',
          ),
          NavigationDestination(
            icon: const Icon(Icons.quiz_outlined),
            selectedIcon: const Icon(Icons.quiz),
            label: 'Quiz',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ONGLET 1 : FORMATION EN 12 ÉTAPES & PROGRESSION
// ============================================================================
class LessonsScreen extends StatefulWidget {
  final bool isKirundi;
  const LessonsScreen({super.key, required this.isKirundi});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final progress = _done.length / avocadoLessons.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE8F5E9),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'Aho ngeze niga' : 'Ma progression de formation',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1B5E20)),
                ),
                const SizedBox(height: 6),
                Text(
                  '${(progress * 100).round()} % — ${_done.length} / ${avocadoLessons.length} ${rn ? "ivyigwa vyarangiye" : "leçons terminées"}',
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(6),
                  color: const Color(0xFF2E7D32),
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...avocadoLessons.map((lesson) {
          final isDone = _done.contains(lesson.number);
          final steps = rn ? lesson.stepsRn : lesson.stepsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF2E7D32) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${lesson.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(
                rn ? lesson.titleRn : lesson.titleFr,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
              ),
              subtitle: Text(
                rn ? lesson.objectiveRn : lesson.objectiveFr,
                style: const TextStyle(fontSize: 12),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...steps.map((s) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $s', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey.shade600 : const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                        ),
                        icon: Icon(isDone ? Icons.replay : Icons.check_circle_outline),
                        label: Text(
                          isDone
                              ? (rn ? 'Nasomye iki cigwa ✓' : 'Leçon terminée ✓')
                              : (rn ? 'Heza iki cigwa' : 'Marquer comme terminée'),
                        ),
                        onPressed: () {
                          setState(() {
                            if (isDone) {
                              _done.remove(lesson.number);
                            } else {
                              _done.add(lesson.number);
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

// ============================================================================
// ONGLET 2 : ÉVALUATION DU TERRAIN & COMPARATIF DES VARIÉTÉS
// ============================================================================
class TerrainAndVarietiesScreen extends StatefulWidget {
  final bool isKirundi;
  const TerrainAndVarietiesScreen({super.key, required this.isKirundi});

  @override
  State<TerrainAndVarietiesScreen> createState() => _TerrainAndVarietiesScreenState();
}

class _TerrainAndVarietiesScreenState extends State<TerrainAndVarietiesScreen> {
  bool _drainsWell = true;
  bool _deepSoil = true;
  bool _hasSun = true;
  bool _drySeasonWater = false;
  bool _strongWind = false;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    int score = 0;
    if (_drainsWell) score++;
    if (_deepSoil) score++;
    if (_hasSun) score++;
    if (_drySeasonWater) score++;
    if (!_strongWind) score++;

    String verdict;
    Color verdictColor;
    if (score >= 4) {
      verdict = rn ? 'Itongo riboneka ko ribereye cane' : 'Conditions apparemment favorables';
      verdictColor = const Color(0xFF2E7D32);
    } else if (score == 3) {
      verdict = rn ? 'Hari ibikwiye kuryohorwa imbere yo gutera' : 'Conditions à améliorer avant plantation';
      verdictColor = const Color(0xFFE65100);
    } else {
      verdict = rn ? 'Banza usabe impanuro umuhinga w’indimo' : 'Évaluation technique recommandée';
      verdictColor = const Color(0xFFD32F2F);
    }

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              labelColor: const Color(0xFF2E7D32),
              indicatorColor: const Color(0xFF2E7D32),
              tabs: [
                Tab(text: rn ? 'Gusuzuma itongo' : 'Mon terrain'),
                Tab(text: rn ? 'Ubwoko bw’avoka' : 'Variétés'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      rn ? 'Itongo ryanje rirabereye avoka ?' : 'Mon terrain est-il adapté à l’avocatier ?',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      title: Text(rn ? 'Amazi ararengana neza imvura iguye ?' : 'L’eau s’écoule-t-elle bien après la pluie ?'),
                      value: _drainsWell,
                      onChanged: (v) => setState(() => _drainsWell = v),
                    ),
                    SwitchListTile(
                      title: Text(rn ? 'Ubutaka buri burebure kandi burakomeye ?' : 'Mon sol est-il profond et fertile ?'),
                      value: _deepSoil,
                      onChanged: (v) => setState(() => _deepSoil = v),
                    ),
                    SwitchListTile(
                      title: Text(rn ? 'Harashika izuba rikwiye ?' : 'Le terrain est-il bien exposé au soleil ?'),
                      value: _hasSun,
                      onChanged: (v) => setState(() => _hasSun = v),
                    ),
                    SwitchListTile(
                      title: Text(rn ? 'Haraboneka amazi mu ci ?' : 'Ai-je accès à l’eau en saison sèche ?'),
                      value: _drySeasonWater,
                      onChanged: (v) => setState(() => _drySeasonWater = v),
                    ),
                    SwitchListTile(
                      title: Text(rn ? 'Haraca umuyaga mwinshi cane ?' : 'Terrain exposé aux vents violents ?'),
                      value: _strongWind,
                      onChanged: (v) => setState(() => _strongWind = v),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      color: verdictColor.withValues(alpha: 0.12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$verdict ($score / 5)',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: verdictColor),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              rn
                                  ? 'Iri suzuma ntirisubirira umuhinga w’indimo.'
                                  : 'Résultat indicatif : ne remplace pas une analyse du sol ni l’avis d’un agronome.',
                              style: const TextStyle(fontSize: 12.5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: avocadoVarieties.length,
                  itemBuilder: (context, i) {
                    final v = avocadoVarieties[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('🥑 ${v.name}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                            const SizedBox(height: 6),
                            Text('${rn ? "Imiterere" : "Forme"} : ${rn ? v.shapeRn : v.shapeFr}'),
                            Text('${rn ? "Igikoba" : "Peau"} : ${rn ? v.skinRn : v.skinFr}'),
                            Text('${rn ? "Imbere" : "Chair"} : ${rn ? v.fleshRn : v.fleshFr}'),
                            const SizedBox(height: 6),
                            Text(
                              '🎯 ${rn ? v.goalRn : v.goalFr}',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFE65100)),
                            ),
                            const SizedBox(height: 4),
                            Text(rn ? v.noteRn : v.noteFr, style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ONGLET 3 : CALCULATEUR DE VERGER & REGISTRE
// ============================================================================
class OrchardToolsScreen extends StatefulWidget {
  final bool isKirundi;
  const OrchardToolsScreen({super.key, required this.isKirundi});

  @override
  State<OrchardToolsScreen> createState() => _OrchardToolsScreenState();
}

class _OrchardToolsScreenState extends State<OrchardToolsScreen> {
  final _lenCtrl = TextEditingController(text: '40');
  final _widCtrl = TextEditingController(text: '40');
  double _spacing = 8.0;
  final _taskCtrl = TextEditingController();
  final _log = [
    'Arrosage des jeunes plants · Aujourd’hui',
    'Vérification du paillage (sans toucher le tronc)',
  ];

  @override
  void dispose() {
    _lenCtrl.dispose();
    _widCtrl.dispose();
    _taskCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final len = double.tryParse(_lenCtrl.text) ?? 0;
    final wid = double.tryParse(_widCtrl.text) ?? 0;
    final area = len * wid;
    final trees = (_spacing > 0) ? (area / (_spacing * _spacing)).floor() : 0;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'Harura ibiti mu murima wawe' : 'Calculer mon verger',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _lenCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: rn ? 'Uburebure (m)' : 'Longueur (m)',
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _widCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: rn ? 'Ubugari (m)' : 'Largeur (m)',
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text('${rn ? "Intera hagati y’ibiti" : "Écartement entre arbres"} : ${_spacing.toInt()} m × ${_spacing.toInt()} m'),
                Slider(
                  value: _spacing,
                  min: 6,
                  max: 10,
                  divisions: 4,
                  activeColor: const Color(0xFF2E7D32),
                  onChanged: (v) => setState(() => _spacing = v),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${rn ? "Uburinganire" : "Surface"} : ${area.toInt()} m²  →  ~$trees ${rn ? "ibiti vy’avoka" : "arbres (estimation théorique)"}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          rn ? 'Ikirangaminsi n’ivyo nakoze mu murima' : 'Mon registre de travaux du verger',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _taskCtrl,
                decoration: InputDecoration(
                  hintText: rn ? 'Ex: Gusakura, kuvomera...' : 'Ex: Désherbage, taille, récolte...',
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32), foregroundColor: Colors.white),
              onPressed: () {
                if (_taskCtrl.text.trim().isEmpty) return;
                setState(() {
                  _log.insert(0, _taskCtrl.text.trim());
                  _taskCtrl.clear();
                });
              },
              child: const Icon(Icons.add),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ..._log.map((entry) => Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline, color: Color(0xFF2E7D32)),
                title: Text(entry, style: const TextStyle(fontSize: 13.5)),
              ),
            )),
      ],
    );
  }
}

// ============================================================================
// ONGLET 4 : FERTILISATION (NPK) & MALADIES
// ============================================================================
class HealthAndNutrientsScreen extends StatelessWidget {
  final bool isKirundi;
  const HealthAndNutrientsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              labelColor: const Color(0xFF2E7D32),
              indicatorColor: const Color(0xFF2E7D32),
              tabs: [
                Tab(text: rn ? 'Indwara n’udukoko' : 'Maladies'),
                Tab(text: rn ? 'Ifumbire (NPK)' : 'Fertilisation'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: avocadoDiseases.length,
                  itemBuilder: (context, i) {
                    final d = avocadoDiseases[i];
                    final advice = rn ? d.adviceRn : d.adviceFr;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ExpansionTile(
                        leading: const Icon(Icons.bug_report, color: Color(0xFFD32F2F)),
                        title: Text(rn ? d.nameRn : d.nameFr, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(rn ? d.symptomsRn : d.symptomsFr, style: const TextStyle(fontSize: 12.5)),
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: advice.map((a) => Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text('• $a', style: const TextStyle(fontSize: 13.5)),
                                  )).toList(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: avocadoNutrients.length,
                  itemBuilder: (context, i) {
                    final n = avocadoNutrients[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFE8F5E9),
                          child: Text(n.symbol, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                        ),
                        title: Text(rn ? n.nameRn : n.nameFr, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(rn ? n.roleRn : n.roleFr),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ONGLET 5 : QUIZ & ÉVALUATION
// ============================================================================
class AvokaQuizScreen extends StatefulWidget {
  final bool isKirundi;
  const AvokaQuizScreen({super.key, required this.isKirundi});

  @override
  State<AvokaQuizScreen> createState() => _AvokaQuizScreenState();
}

class _AvokaQuizScreenState extends State<AvokaQuizScreen> {
  int _idx = 0;
  int? _chosen;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final q = avokaQuizzes[_idx];
    final opts = rn ? q.optionsRn : q.optionsFr;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Quiz ${_idx + 1} / ${avokaQuizzes.length}',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
        ),
        const SizedBox(height: 8),
        Text(rn ? q.questionRn : q.questionFr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...List.generate(opts.length, (i) {
          Color? bg;
          if (_chosen != null) {
            if (i == q.correctIndex) bg = Colors.green.shade100;
            if (i == _chosen && i != q.correctIndex) bg = Colors.red.shade100;
          }
          return Card(
            color: bg,
            child: ListTile(
              title: Text(opts[i], style: const TextStyle(fontSize: 14)),
              onTap: () => setState(() => _chosen = i),
            ),
          );
        }),
        if (_chosen != null) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(10)),
            child: Text(rn ? q.explanationRn : q.explanationFr, style: const TextStyle(fontSize: 13.5)),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32), foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                _chosen = null;
                _idx = (_idx + 1) % avokaQuizzes.length;
              });
            },
            child: Text(rn ? 'Ikibazo gikurikira' : 'Question suivante'),
          ),
        ],
      ],
    );
  }
}
