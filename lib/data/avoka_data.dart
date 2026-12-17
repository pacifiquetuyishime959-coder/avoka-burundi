class AvocadoVariety {
  final String name;
  final String shapeFr;
  final String shapeRn;
  final String skinFr;
  final String skinRn;
  final String fleshFr;
  final String fleshRn;
  final String goalFr;
  final String goalRn;
  final String noteFr;
  final String noteRn;

  const AvocadoVariety({
    required this.name,
    required this.shapeFr,
    required this.shapeRn,
    required this.skinFr,
    required this.skinRn,
    required this.fleshFr,
    required this.fleshRn,
    required this.goalFr,
    required this.goalRn,
    required this.noteFr,
    required this.noteRn,
  });
}

class AvocadoLesson {
  final int number;
  final String titleFr;
  final String titleRn;
  final String objectiveFr;
  final String objectiveRn;
  final List<String> stepsFr;
  final List<String> stepsRn;

  const AvocadoLesson({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.objectiveFr,
    required this.objectiveRn,
    required this.stepsFr,
    required this.stepsRn,
  });
}

class NutrientInfo {
  final String symbol;
  final String nameFr;
  final String nameRn;
  final String roleFr;
  final String roleRn;

  const NutrientInfo({
    required this.symbol,
    required this.nameFr,
    required this.nameRn,
    required this.roleFr,
    required this.roleRn,
  });
}

class DiseaseInfo {
  final String nameFr;
  final String nameRn;
  final String symptomsFr;
  final String symptomsRn;
  final List<String> adviceFr;
  final List<String> adviceRn;

  const DiseaseInfo({
    required this.nameFr,
    required this.nameRn,
    required this.symptomsFr,
    required this.symptomsRn,
    required this.adviceFr,
    required this.adviceRn,
  });
}

class AvokaQuiz {
  final String questionFr;
  final String questionRn;
  final List<String> optionsFr;
  final List<String> optionsRn;
  final int correctIndex;
  final String explanationFr;
  final String explanationRn;

  const AvokaQuiz({
    required this.questionFr,
    required this.questionRn,
    required this.optionsFr,
    required this.optionsRn,
    required this.correctIndex,
    required this.explanationFr,
    required this.explanationRn,
  });
}

const List<AvocadoVariety> avocadoVarieties = [
  AvocadoVariety(
    name: 'Hass',
    shapeFr: 'Ovale',
    shapeRn: 'Uburorere (Ovale)',
    skinFr: 'Épaisse, rugueuse et bosselée ; devient violet foncé à noire à maturité.',
    skinRn: 'Igikoba kinini kandi kigoranye ; gihinduka umukara/umufiriyete igihe ihishije.',
    fleshFr: 'Crémeuse, riche en huile.',
    fleshRn: 'Iraryoha cane kandi irimwo amavuta menshi.',
    goalFr: 'Filière commerciale et exportation potentielle.',
    goalRn: 'Ubudandaji no gushora hanze y’igihugu.',
    noteFr: 'Forte valeur commerciale recherchée. Valider localement l’adaptation à votre zone.',
    noteRn: 'Ironderwa cane ku masoko. Banza ubaze umuhinga w’indimo wo mu karere kawe.',
  ),
  AvocadoVariety(
    name: 'Booth 8',
    shapeFr: 'Généralement ovale',
    shapeRn: 'Uburorere',
    skinFr: 'Verte, relativement épaisse.',
    skinRn: 'Icigwa c’ibibabi (icatsi kibisi), gikomeye.',
    fleshFr: 'Jaune pâle à crème.',
    fleshRn: 'Umuhondo utose.',
    goalFr: 'Production selon conditions locales.',
    goalRn: 'Umusaruro ukwiranye n’akarere.',
    noteFr: 'À considérer pour certaines zones tropicales chaudes.',
    noteRn: 'Ikwiranye n’uturere dushushe.',
  ),
  AvocadoVariety(
    name: 'Fuerte',
    shapeFr: 'Piriforme (en forme de poire)',
    shapeRn: 'Ikimeze nk’ipwera',
    skinFr: 'Verte, relativement fine et lisse.',
    skinRn: 'Icatsi kibisi, gito kandi kigororotse.',
    fleshFr: 'Crémeuse et savoureuse.',
    fleshRn: 'Iraryoha cane.',
    goalFr: 'Production et commercialisation locale.',
    goalRn: 'Umusaruro n’ubudandaji bw’imbere mu gihugu.',
    noteFr: 'Excellente qualité gustative.',
    noteRn: 'Irafise akanovera keza cane.',
  ),
  AvocadoVariety(
    name: 'Choquette',
    shapeFr: 'Ovale ou piriforme, généralement volumineux',
    shapeRn: 'Ibinini cane',
    skinFr: 'Verte, relativement lisse.',
    skinRn: 'Icatsi kibisi, kigororotse.',
    fleshFr: 'Jaune pâle.',
    fleshRn: 'Umuhondo utose.',
    goalFr: 'Production et marchés selon débouchés.',
    goalRn: 'Umusaruro n’amasoko abonetse.',
    noteFr: 'Fruits de gros calibre.',
    noteRn: 'Ivamo ivyamwa binini.',
  ),
];

const List<AvocadoLesson> avocadoLessons = [
  AvocadoLesson(
    number: 1,
    titleFr: 'Découvrir l’avocatier et son importance',
    titleRn: 'Kumenya igiti c’avoka n’akamaro kaco',
    objectiveFr: 'Comprendre le potentiel alimentaire, économique et environnemental de l’avocatier au Burundi.',
    objectiveRn: 'Gutahura akamaro k’avoka ku mfungurwa, ubutunzi n’ibidukikije mu Burundi.',
    stepsFr: [
      'L’avocatier aide à diversifier les revenus des ménages et des jeunes agriculteurs.',
      'Une filière organisée et de qualité ouvre la voie vers les marchés locaux et d’exportation.',
      'La réussite dépend du choix du terrain, des plants de qualité et du bon entretien.',
    ],
    stepsRn: [
      'Avoka ifasha kwongereza ubutunzi bw’ingo n’urwaruka.',
      'Umusaruro mwiza utuma tubona amasoko y’imbere mu gihugu no hanze.',
      'Intsinzi iva ku guhitamwo itongo ryiza, ingemwe nziza no kubungabunga ibiti.',
    ],
  ),
  AvocadoLesson(
    number: 2,
    titleFr: 'Choisir le terrain et comprendre le climat',
    titleRn: 'Guhitamwo itongo no gutahura ikirere',
    objectiveFr: 'Vérifier le sol, le drainage, l’eau, le soleil et l’altitude avant de planter.',
    objectiveRn: 'Gusuzuma ubutaka, amazi, izuba n’ubutumburuke imbere yo gutera.',
    stepsFr: [
      'Privilégiez un sol profond, fertile, bien drainé et riche en matière organique.',
      'Évitez les sols marécageux ou compacts où l’eau stagne (risque pour les racines).',
      'Assurez un bon ensoleillement et un accès à l’eau en saison sèche.',
    ],
    stepsRn: [
      'Hitamwo ubutaka burebure, bufise intabire kandi amazi atahagararamwo.',
      'Irinda ubutaka bw’ibishanga amazi ahagararamwo kuko biboza imizi.',
      'Raba ko hari izuba rikwiye n’amazi mu ci.',
    ],
  ),
  AvocadoLesson(
    number: 3,
    titleFr: 'Choisir la bonne variété',
    titleRn: 'Guhitamwo ubwoko bwiza bw’avoka',
    objectiveFr: 'Adapter la variété (Hass, Booth 8, Fuerte, Choquette) à votre zone et à votre marché.',
    objectiveRn: 'Guhitamwo ubwoko bukwiranye n’akarere kawe n’isoko.',
    stepsFr: [
      'Hass est très recherchée pour les marchés commerciaux et l’exportation.',
      'Fuerte offre une très bonne qualité gustative.',
      'Faites toujours valider le choix final par un agronome local.',
    ],
    stepsRn: [
      'Hass ironderwa cane ku masoko yo hanze.',
      'Fuerte iraryoha cane.',
      'Banza usabe impanuro umuhinga w’indimo wo hafi yawe.',
    ],
  ),
  AvocadoLesson(
    number: 4,
    titleFr: 'Créer une pépinière',
    titleRn: 'Gukora irerero ry’ingemwe',
    objectiveFr: 'Produire des plants sains en 6 étapes simples.',
    objectiveRn: 'Gutegura ingemwe nziza mu ntambwe 6.',
    stepsFr: [
      'Choisir un emplacement plat ou légèrement incliné, bien drainé et proche de l’eau.',
      'Préparer sachets, graines saines, terre végétale, sable propre, compost et ombrière.',
      'Semer, arroser sans excès, désherber et éliminer les plants faibles.',
    ],
    stepsRn: [
      'Hitamwo ahantu hadahagarara amazi kandi hafi y’amazi.',
      'Tegura amashashi, imbuto nziza, ifumbire n’igicucu.',
      'Tera, uvomere bikwiye, usakure kandi ukuremo ingemwe zidashitse.',
    ],
  ),
  AvocadoLesson(
    number: 5,
    titleFr: 'Comprendre le greffage',
    titleRn: 'Gutahura ibijanye no kugerefa (greffage)',
    objectiveFr: 'Savoir pourquoi les plants greffés sont recommandés pour un verger commercial.',
    objectiveRn: 'Kumenya igituma ingemwe zigerefwe ari nziza cane.',
    stepsFr: [
      'Un plant greffé garantit la variété exacte souhaitée (ex. Hass).',
      'Il entre généralement en production plus rapidement et de façon plus homogène.',
      'Veillez à ce que le point de greffe reste toujours au-dessus du sol à la plantation.',
    ],
    stepsRn: [
      'Urugemwe rugerefwe rutanga ubwoko nyabwo wifuza (nk’akarorero Hass).',
      'Rwama vuba kandi neza.',
      'Aho bagerefiye hategerezwa kuguma hejuru y’ubutaka igihe utera.',
    ],
  ),
  AvocadoLesson(
    number: 6,
    titleFr: 'Préparer le terrain et planter',
    titleRn: 'Gutegura itongo no gutera',
    objectiveFr: 'Apprendre à planter correctement un jeune avocatier.',
    objectiveRn: 'Kwiga gutera neza igiti c’avoka.',
    stepsFr: [
      'Préparez un terrain bien drainé avec des mesures anti-érosives si la pente est forte.',
      'Creusez le trou et mélangez la terre superficielle avec du compost bien décomposé.',
      'Retirez le sachet sans casser la motte, placez le plant au centre et tassez légèrement.',
      'Arrosez immédiatement, installez un tuteur si besoin et posez du paillage sans toucher le tronc.',
    ],
    stepsRn: [
      'Tegura itongo amazi atahagararamwo kandi ukingire inkukura.',
      'Imba icobo uvange ubutaka bwo hejuru n’ifumbire yaboze neza.',
      'Kura ishashi utavuze itaka ku mizi, ushire igiti hagati.',
      'Vomera ubwo nyene, ushireho igiti cogishigikira kandi usase isaso idakora ku giti.',
    ],
  ),
  AvocadoLesson(
    number: 7,
    titleFr: 'Fertiliser correctement',
    titleRn: 'Gufumbira neza',
    objectiveFr: 'Nourrir l’arbre selon son âge sans brûler les racines.',
    objectiveRn: 'Gufumbira ibiti bikwiranye n’imyaka yavyo.',
    stepsFr: [
      'Utilisez du compost ou du fumier bien décomposé.',
      'Ne mettez jamais d’engrais concentré directement contre le tronc.',
      'Les doses précises doivent être validées selon l’analyse du sol.',
    ],
    stepsRn: [
      'Koresha ifumbire yaboze neza.',
      'Ntukigere ushira ifumbire ikaze ku giti nyaco.',
      'Ingero nyazo zitegerezwa kwemezwa n’abahinga.',
    ],
  ),
  AvocadoLesson(
    number: 8,
    titleFr: 'Entretenir mon verger',
    titleRn: 'Kubungabunga umurima w’avoka',
    objectiveFr: 'Maîtriser le désherbage, le paillage, l’irrigation, la taille et les cultures intercalaires.',
    objectiveRn: 'Kumenya gusakura, gusasa, kuvomera no gutunganya amashami.',
    stepsFr: [
      'Désherbez régulièrement sans blesser les racines superficielles.',
      'Le paillage conserve l’humidité et limite l’érosion.',
      'Les jeunes arbres peuvent être associés au haricot ou à l’arachide au début.',
    ],
    stepsRn: [
      'Sakura kenshi utavuna imizi yo hejuru.',
      'Isaso ibika amazi mu butaka ikanakingira inkukura.',
      'Mu myaka ya mbere urashobora kuvanga n’ibiharage canke ibiyoba.',
    ],
  ),
  AvocadoLesson(
    number: 9,
    titleFr: 'Prévenir les maladies et les ravageurs',
    titleRn: 'Gukinga indwara n’udukoko',
    objectiveFr: 'Repérer tôt les symptômes et demander l’avis d’un agronome.',
    objectiveRn: 'Kumenya ibimenyetso hakiri kare no gusaba impanuro.',
    stepsFr: [
      'Un bon drainage prévient la pourriture des racines.',
      'Éliminez les fruits ou branches atteints et aérez la végétation.',
      'Utilisez uniquement les traitements autorisés au Burundi sur conseil professionnel.',
    ],
    stepsRn: [
      'Amazi adahagarara akingira ukubora kw’imizi.',
      'Kura ivyamwa canke amashami yarwaye.',
      'Koresha gusa imiti yemewe mu Burundi.',
    ],
  ),
  AvocadoLesson(
    number: 10,
    titleFr: 'Préparer la récolte',
    titleRn: 'Gutegura isarura',
    objectiveFr: 'Récolter au bon stade sans abîmer les fruits.',
    objectiveRn: 'Gusoroma ivyamwa bihishije neza utabikomeretsa.',
    stepsFr: [
      'Ne vous fiez pas uniquement à la couleur pour récolter.',
      'Coupez le fruit avec une petite partie du pédoncule sans tirer dessus.',
      'Utilisez des caisses propres et évitez de laisser les fruits au soleil.',
    ],
    stepsRn: [
      'Ntusorome uraba ibara gusa.',
      'Keba icamwa usigaranye akatsi gato hejuru.',
      'Shira mu bikopo bisukuye kandi ntusige ku zuba.',
    ],
  ),
  AvocadoLesson(
    number: 11,
    titleFr: 'Conserver et commercialiser mes avocats',
    titleRn: 'Kubika no kudandaza avoka',
    objectiveFr: 'Réduire les pertes après récolte et améliorer la qualité commerciale.',
    objectiveRn: 'Kugabanya ibyononekara inyuma y’isarura.',
    stepsFr: [
      'Triez les fruits selon leur calibre, leur état sanitaire et leur maturité.',
      'Tenez un registre précis des récoltes, ventes et pertes.',
      'Manipulez les avocats avec soin pendant le transport.',
    ],
    stepsRn: [
      'Sobanura ivyamwa ukurikije ubunini n’uko bimeze.',
      'Andika umusaruro wose, ivyo wadandaje n’ivyononekaye.',
      'Bitwarwe neza mu nzira.',
    ],
  ),
  AvocadoLesson(
    number: 12,
    titleFr: 'Comprendre les marchés et l’exportation',
    titleRn: 'Gutahura amasoko no gushora hanze',
    objectiveFr: 'Découvrir les exigences de qualité, de traçabilité et d’organisation.',
    objectiveRn: 'Kumenya ibisabwa kugira avoka ishorwe hanze.',
    stepsFr: [
      'Les marchés d’exportation exigent calibre régulier, qualité phytosanitaire et traçabilité.',
      'S’organiser en coopérative aide à réunir des volumes suffisants.',
      'Vérifiez toujours les règles officielles et les acheteurs avant de vous engager.',
    ],
    stepsRn: [
      'Amasoko yo hanze asaba ivyamwa vyiza, bisukuye kandi bizwi aho biva.',
      'Kwishira hamwe mu mashirahamwe birafasha.',
      'Banza usuzume amategeko n’abaguzi bemewe.',
    ],
  ),
];

const List<NutrientInfo> avocadoNutrients = [
  NutrientInfo(
    symbol: 'N',
    nameFr: 'Azote',
    nameRn: 'Azote',
    roleFr: 'Favorise la croissance des feuilles et des pousses.',
    roleRn: 'Ituma amababi n’amashami bikura neza.',
  ),
  NutrientInfo(
    symbol: 'P',
    nameFr: 'Phosphore',
    nameRn: 'Phosphore',
    roleFr: 'Contribue au développement racinaire et à l’énergie.',
    roleRn: 'Ifasha imizi gukomera.',
  ),
  NutrientInfo(
    symbol: 'K',
    nameFr: 'Potassium',
    nameRn: 'Potassium',
    roleFr: 'Contribue au développement et à la qualité des fruits.',
    roleRn: 'Ituma ivyamwa biba vyiza kandi binini.',
  ),
  NutrientInfo(
    symbol: 'Ca',
    nameFr: 'Calcium',
    nameRn: 'Calcium',
    roleFr: 'Participe à la solidité des tissus végétaux.',
    roleRn: 'Ikomereza igiti n’ivyamwa.',
  ),
  NutrientInfo(
    symbol: 'Mg',
    nameFr: 'Magnésium',
    nameRn: 'Magnésium',
    roleFr: 'Intervient dans la formation de la chlorophylle.',
    roleRn: 'Ituma amababi agira ibara ryiza.',
  ),
  NutrientInfo(
    symbol: 'Zn',
    nameFr: 'Zinc',
    nameRn: 'Zinc',
    roleFr: 'Contribue au développement des jeunes pousses.',
    roleRn: 'Ifasha amashami mashasha gukura.',
  ),
  NutrientInfo(
    symbol: 'B',
    nameFr: 'Bore',
    nameRn: 'Bore',
    roleFr: 'Joue un rôle clé dans la floraison et la fructification.',
    roleRn: 'Ifasha mu gihe c’amashurwe n’ukwama.',
  ),
];

const List<DiseaseInfo> avocadoDiseases = [
  DiseaseInfo(
    nameFr: 'Pourriture des racines',
    nameRn: 'Ukubora kw’imizi',
    symptomsFr: 'Jaunissement des feuilles, flétrissement, dépérissement progressif.',
    symptomsRn: 'Amababi ahera ubuhoro, igiti kirarabana kigapfa bukebuke.',
    adviceFr: [
      'Vérifier le drainage du terrain et éviter les excès d’eau.',
      'Utiliser des plants sains.',
      'Demander une évaluation technique si les symptômes persistent.',
    ],
    adviceRn: [
      'Suzuma ko amazi adahagarara mu itongo.',
      'Koresha ingemwe nziza.',
      'Baza umuhinga w’indimo.',
    ],
  ),
  DiseaseInfo(
    nameFr: 'Anthracnose',
    nameRn: 'Anthracnose (Ibibara ku vyamwa)',
    symptomsFr: 'Taches noires sur les fruits et pourriture pendant la maturation.',
    symptomsRn: 'Ibibara vyirabura ku vyamwa bikabiboza.',
    adviceFr: [
      'Éliminer les fruits atteints et éviter l’humidité excessive.',
      'Maintenir un verger bien entretenu et aéré.',
      'Consulter un spécialiste pour tout traitement autorisé.',
    ],
    adviceRn: [
      'Kura ivyamwa vyarwaye kandi usakure umurima.',
      'Saba impanuro umuhinga imbere yo gukoresha umuti.',
    ],
  ),
  DiseaseInfo(
    nameFr: 'Cercosporiose',
    nameRn: 'Cercosporiose',
    symptomsFr: 'Taches brunes ou violacées sur les feuilles ou les fruits.',
    symptomsRn: 'Ibibara ku mababi canke ku vyamwa.',
    adviceFr: [
      'Surveiller l’évolution et éliminer les parties atteintes.',
      'Maintenir une bonne aération de la végétation.',
    ],
    adviceRn: [
      'Kurikiranira hafi ukureko ibice vyarwaye.',
      'Raba ko umuyaga ucamwo neza.',
    ],
  ),
  DiseaseInfo(
    nameFr: 'Ravageurs (cochenilles, pucerons, acariens, mouches)',
    nameRn: 'Udukoko (cochenilles, pucerons, acariens, mouches)',
    symptomsFr: 'Présence d’insectes, feuilles déformées ou fruits piqués.',
    symptomsRn: 'Udukoko ku biti, amababi yizinga canke ivyamwa bitobowe.',
    adviceFr: [
      'Inspecter régulièrement le dessous des feuilles et les fruits.',
      'Demander conseil avant d’utiliser un produit phytosanitaire.',
    ],
    adviceRn: [
      'Suzuma kenshi munsi y’amababi no ku vyamwa.',
      'Banza usabe impanuro imbere yo gukoresha umuti.',
    ],
  ),
];

const List<AvokaQuiz> avokaQuizzes = [
  AvokaQuiz(
    questionFr: 'Quel type de sol faut-il privilégier pour cultiver l’avocatier ?',
    questionRn: 'Ni ubuhe butaka bwiza bwo guteramwo avoka ?',
    optionsFr: [
      'Un sol marécageux où l’eau stagne',
      'Un sol profond et bien drainé',
      'Un sol constamment inondé',
    ],
    optionsRn: [
      'Ubutaka bw’igishanga amazi ahagararamwo',
      'Ubutaka burebure kandi amazi adahagararamwo',
      'Ubutaka bwuzuyemwo amazi iminsi yose',
    ],
    correctIndex: 1,
    explanationFr: 'L’avocatier déteste l’eau stagnante qui fait pourrir ses racines. Un sol profond et bien drainé est essentiel.',
    explanationRn: 'Igiti c’avoka ntigikunda amazi ahagarara kuko aboza imizi.',
  ),
  AvokaQuiz(
    questionFr: 'Quelle variété d’avocat est particulièrement recherchée pour l’exportation ?',
    questionRn: 'Ni ubuhe bwoko bw’avoka buronderwa cane ku masoko yo hanze ?',
    optionsFr: ['Hass', 'Une variété inconnue non greffée', 'Aucune variété'],
    optionsRn: ['Hass', 'Ubwoko butazwi', 'Nta na bumwe'],
    correctIndex: 0,
    explanationFr: 'La variété Hass a une peau épaisse qui résiste bien au transport et une chair crémeuse très appréciée.',
    explanationRn: 'Hass irafise igikoba gikomeye kandi iraryoha cane.',
  ),
  AvokaQuiz(
    questionFr: 'Lors de la plantation d’un avocatier greffé, où doit se trouver le point de greffe ?',
    questionRn: 'Igihe utera avoka igerefwe, aho bagerefiye hategerezwa kuba hehe ?',
    optionsFr: [
      'Complètement enterré sous le sol',
      'Toujours au-dessus du sol',
      'Couvert de fumier humide',
    ],
    optionsRn: [
      'Munsi y’ubutaka',
      'Hejuru y’ubutaka iminsi yose',
      'Hapfukishije ifumbire',
    ],
    correctIndex: 1,
    explanationFr: 'Garder le point de greffe au-dessus du sol évite les maladies et empêche le porte-greffe de prendre le dessus.',
    explanationRn: 'Biguma hejuru y’ubutaka kugira igiti ntigirware.',
  ),
];
