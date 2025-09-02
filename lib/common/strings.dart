// lib/common/strings.dart

enum AppLang { fr, en, sw }

/// Global strings accessor.
/// Set S.lang = AppLang.en (or .sw, .fr) and rebuild widgets to switch.
class S {
  static AppLang lang = AppLang.fr; // default French

  // ===== HOME =====
  static _Home get home => _pick(
    fr: const _Home(
      appName: 'Nyimbo za Mungu',
      tagline: 'Chantons ensemble. Une seule voix.',
      openSongbook: 'Ouvrir le Recueil',
      aboutCredits: 'À propos & Crédits',
      favorites: 'Mes Favoris',
      supportUs: 'Nous Soutenir',
      languageFr: 'Français',
      languageEn: 'Anglais',
      languageSw: 'Swahili',
      theme: 'Thème',
      themeLabel: 'Thème',
    ),
    en: const _Home(
      appName: 'Nyimbo za Mungu',
      tagline: 'Let’s sing together. One voice.',
      openSongbook: 'Open Songbook',
      aboutCredits: 'About & Credits',
      favorites: 'My Favorites',
      supportUs: 'Support Us',
      languageFr: 'French',
      languageEn: 'English',
      languageSw: 'Swahili',
      theme: 'Theme',
      themeLabel: 'Theme',
    ),
    sw: const _Home(
      appName: 'Nyimbo za Mungu',
      tagline: 'Tuimbe pamoja. Sauti moja.',
      openSongbook: 'Fungua Kitabu cha Nyimbo',
      aboutCredits: 'Kuhusu & Sifa',
      favorites: 'Vipendwa Vyangu',
      supportUs: 'Tusaidie',
      languageFr: 'Kifaransa',
      languageEn: 'Kiingereza',
      languageSw: 'Kiswahili',
      theme: 'Mandhari',
      themeLabel: 'Mandhari',
    ),
  );

  // ===== FAVORITES PAGE =====
  static _FavoritesPage get favPage => _pick(
    fr: const _FavoritesPage(
      emptyTitle: 'Aucun favori pour le moment.',
      emptyHint: "Touchez l'icône cœur sur une chanson pour l'ajouter ici.",
    ),
    en: const _FavoritesPage(
      emptyTitle: 'No favorite yet.',
      emptyHint: 'Tap the heart icon on a song to add it here.',
    ),
    sw: const _FavoritesPage(
      emptyTitle: 'Bado hakuna kipendwa.',
      emptyHint: 'Gusa ikoni ya moyo kwenye wimbo ili uongezwe hapa.',
    ),
  );

  // ===== ABOUT PAGE =====
  static _About get about => _pick(
    fr: const _About(
      title: 'À propos',
      version: 'Version 1.0',
      blurb:
      'Cette application est une collection numérique des chants « Nyimbo za Mungu ». '
          'Elle permet de parcourir et rechercher les cantiques par numéro ou par titre, '
          "d'afficher les paroles, et d'offrir une expérience simple et claire pour le chant en communauté.",
      devHeader: 'Développée par Nephsonic (Pty) Ltd.',
      devDesc:
      "Nephsonic est une entreprise qui accompagne les organisations et les particuliers dans la conception d'applications mobiles (Android & iOS), de logiciels PC, de sites web, de solutions graphiques et de stratégies digitales.",
      website: 'Site web : www.nephsonic.com',
      email: 'Email : contact@nephsonic.com',
      facebook: 'Facebook : Nephsonic Design',
    ),
    en: const _About(
      title: 'About',
      version: 'Version 1.0',
      blurb:
      'This application is a digital collection of the “Nyimbo za Mungu” hymns. '
          'It lets you browse and search by number or title, view lyrics, and enjoy a simple, clear experience for communal singing.',
      devHeader: 'Developed by Nephsonic (Pty) Ltd.',
      devDesc:
      'Nephsonic helps organizations and individuals build mobile apps (Android & iOS), desktop software, websites, graphic solutions, and digital strategies.',
      website: 'Website: www.nephsonic.com',
      email: 'Email: contact@nephsonic.com',
      facebook: 'Facebook: Nephsonic Design',
    ),
    sw: const _About(
      title: 'Kuhusu',
      version: 'Toleo 1.0',
      blurb:
      'Programu hii ni mkusanyiko wa kidijitali wa nyimbo “Nyimbo za Mungu”. '
          'Inakuwezesha kuvinjari na kutafuta kwa namba au kichwa, kuona mashairi, na kupata matumizi rahisi na wazi kwa kuimba pamoja.',
      devHeader: 'Imetengenezwa na Nephsonic (Pty) Ltd.',
      devDesc:
      'Nephsonic huwasaidia mashirika na watu binafsi kutengeneza programu za simu (Android & iOS), programu za kompyuta, tovuti, suluhu za picha, na mikakati ya kidijitali.',
      website: 'Tovuti: www.nephsonic.com',
      email: 'Barua pepe: contact@nephsonic.com',
      facebook: 'Facebook: Nephsonic Design',
    ),
  );

  // ===== SUPPORT PAGE =====
  static _Support get support => _pick(
    fr: const _Support(
      title: 'Nous soutenir',
      p1: "Cette application est totalement gratuite, et nous n'avons pas l'intention d'y afficher des publicités. "
          'Cependant, son bon fonctionnement implique des coûts réels : hébergement, maintenance régulière, mises à jour techniques et développement de nouvelles fonctionnalités.',
      p2: 'Ces travaux nécessitent du temps, des efforts et des ressources financières. '
          "Votre soutien est donc essentiel afin de garantir que l'application continue d'exister et de s'améliorer.",
      thanks: "Merci d'avance pour votre appui",
      donateHeader: '1. Faire un don',
      donateText:
      'Vous pouvez nous soutenir par un don financier. Chaque contribution, même modeste, nous aide à couvrir:\n'
          '• les frais d’hébergement et de maintenance,\n'
          '• les mises à jour techniques,\n'
          '• l’ajout de nouveaux chants et fonctionnalités.',
      donateMethodsHeader: 'Moyens de don disponibles :',
      airtel: 'Airtel Money : +243 99 7575 176',
      illico: 'Illico Cash : +243 99 7575 176',
      paypal: 'PayPal : paypal.me/nephtalitshitadi',
      bank: 'Virement bancaire : Écrivez-nous à contact@nephsonic.com',
      shareHeader: "2. Partager l'application",
      shareText:
      'Vous pouvez également nous aider en parlant de Nyimbo za Mungu autour de vous :\n'
          '• Partagez le lien de téléchargement avec vos amis, votre famille et votre église.\n'
          "• Plus nous sommes nombreux, plus l'application sera vivante et utile.",
      shareCta: 'Partager',
      feedbackHeader: '3. Donner votre avis',
      feedbackText:
      'Vos retours sont précieux pour nous aider à améliorer l’expérience :\n'
          '• Envoyez vos suggestions et remarques à contact@nephsonic.com.\n'
          '• Laissez une note et un commentaire sur le Store afin d’aider d’autres personnes à découvrir l’application.',
      copyEmailCta: "Copier l'email",
      proposeHeader: '4. Proposer des Ajouts',
      proposeText:
      'Vous remarquez une erreur dans les paroles ? Un chant manquant ? Écrivez-nous pour nous aider à enrichir le recueil.',
      transparencyHeader: 'Transparence',
      transparencyText:
      'Nous n’affichons aucune publicité et ne revendons aucune donnée personnelle. '
          'Les dons servent exclusivement au maintien, à l’amélioration et au développement de l’application.',
      footerDev: 'Développée par Nephsonic (Pty) Ltd.',
      footerSite: 'Site web : www.nephsonic.com',
      footerEmail: 'Email : contact@nephsonic.com',
      footerFb: 'Facebook : Nephsonic Design',
    ),
    en: const _Support(
      title: 'Support Us',
      p1: 'This app is completely free, and we do not intend to run ads. '
          'However, proper operation incurs real costs: hosting, regular maintenance, technical updates, and new feature development.',
      p2: 'These efforts require time, work, and financial resources. '
          'Your support is essential to keep the app alive and improving.',
      thanks: 'Thank you in advance for your support',
      donateHeader: '1. Make a donation',
      donateText:
      'You can support us with a financial gift. Every contribution—even small—helps us cover:\n'
          '• hosting and maintenance costs,\n'
          '• technical updates,\n'
          '• adding new hymns and features.',
      donateMethodsHeader: 'Available donation methods:',
      airtel: 'Airtel Money: +243 99 7575 176',
      illico: 'Illico Cash: +243 99 7575 176',
      paypal: 'PayPal: paypal.me/nephtalitshitadi',
      bank: 'Bank transfer: Write to us at contact@nephsonic.com',
      shareHeader: '2. Share the app',
      shareText:
      'You can also help by telling others about Nyimbo za Mungu:\n'
          '• Share the download link with friends, family, and your church.\n'
          '• The more we are, the more alive and useful the app will be.',
      shareCta: 'Share',
      feedbackHeader: '3. Give feedback',
      feedbackText:
      'Your feedback is valuable to help us improve the experience:\n'
          '· Send suggestions and remarks to contact@nephsonic.com.\n'
          '· Leave a rating and a review on the Store to help others discover the app.',
      copyEmailCta: 'Copy email',
      proposeHeader: '4. Suggest Additions',
      proposeText:
      'Notice a lyric error? A missing hymn? Write to us to help enrich the collection.',
      transparencyHeader: 'Transparency',
      transparencyText:
      'We do not show ads and we never sell personal data. '
          'Donations are used only for maintenance, improvements, and development of the app.',
      footerDev: 'Developed by Nephsonic (Pty) Ltd.',
      footerSite: 'Website: www.nephsonic.com',
      footerEmail: 'Email: contact@nephsonic.com',
      footerFb: 'Facebook: Nephsonic Design',
    ),
    sw: const _Support(
      title: 'Tusaidie',
      p1: 'Programu hii ni bure kabisa, na hatuna mpango wa kuweka matangazo. '
          'Hata hivyo, uendeshaji wake mzuri una gharama halisi: hifadhi ya seva, matengenezo ya mara kwa mara, masasisho ya kiufundi, na uundaji wa vipengele vipya.',
      p2: 'Kazi hizi zinahitaji muda, juhudi na rasilimali za kifedha. '
          'Msaada wako ni muhimu ili kuhakikisha programu inaendelea kuwepo na kuboreshwa.',
      thanks: 'Asante mapema kwa msaada wako',
      donateHeader: '1. Toa mchango',
      donateText:
      'Unaweza kutusaidia kwa mchango wa kifedha. Kila mchango—hata mdogo—hutusaidia kugharamia:\n'
          '• gharama za hifadhi na matengenezo,\n'
          '• masasisho ya kiufundi,\n'
          '• kuongeza nyimbo na vipengele vipya.',
      donateMethodsHeader: 'Njia za kuchangia:',
      airtel: 'Airtel Money: +243 99 7575 176',
      illico: 'Illico Cash: +243 99 7575 176',
      paypal: 'PayPal: paypal.me/nephtalitshitadi',
      bank: 'Uhamisho wa benki: Tuandikie kupitia contact@nephsonic.com',
      shareHeader: '2. Sambaza programu',
      shareText:
      'Pia unaweza kusaidia kwa kuwaambia wengine kuhusu Nyimbo za Mungu:\n'
          '• Shiriki kiungo cha kupakua na marafiki, familia, na kanisa lako.\n'
          '• Kadiri tunavyoongezeka, ndivyo programu itakavyokuwa hai na yenye manufaa.',
      shareCta: 'Sambaza',
      feedbackHeader: '3. Toa maoni',
      feedbackText:
      'Maoni yako ni muhimu ili kuboresha matumizi:\n'
          '· Tuma mapendekezo na maoni kwa contact@nephsonic.com.\n'
          '· Weka alama na maoni kwenye Duka (Store) ili kuwasaidia wengine kuigundua.',
      copyEmailCta: 'Nakili barua pepe',
      proposeHeader: '4. Pendekeza nyongeza',
      proposeText:
      'Umeona kosa kwenye mashairi? Wimbo umekosekana? Tuandikie ili kutusaidia kuendelea kuboresha mkusanyiko.',
      transparencyHeader: 'Uwazi',
      transparencyText:
      'Hatuonyeshi matangazo wala kuuza data za watu. '
          'Michango hutumika tu kwa matengenezo, maboresho, na maendeleo ya programu.',
      footerDev: 'Imetengenezwa na Nephsonic (Pty) Ltd.',
      footerSite: 'Tovuti: www.nephsonic.com',
      footerEmail: 'Barua pepe: contact@nephsonic.com',
      footerFb: 'Facebook: Nephsonic Design',
    ),
  );

  // ===== SONG LIST PAGE =====
  static _SongList get list => _pick(
    fr: const _SongList(
      title: 'Recueil de cantiques',
      searchHint: 'Rechercher Ici (titre ou numéro)',
      modeList: 'Numéro + Titre',
      modeNumbers: 'Numéros',
      footerDev: 'Développée par Nephsonic',
    ),
    en: const _SongList(
      title: 'Hymnbook',
      searchHint: 'Search here (title or number)',
      modeList: 'Number + Title',
      modeNumbers: 'Numbers',
      footerDev: 'Developed by Nephsonic',
    ),
    sw: const _SongList(
      title: 'Mkusanyiko wa Nyimbo',
      searchHint: 'Tafuta hapa (kichwa au namba)',
      modeList: 'Namba + Kichwa',
      modeNumbers: 'Namba',
      footerDev: 'Imetengenezwa na Nephsonic',
    ),
  );

  // ===== SONG DETAIL PAGE =====
  static _SongDetail get detail => _pick(
    fr: const _SongDetail(
      back: 'Retourner',
      zoom: 'Zoom',
    ),
    en: const _SongDetail(
      back: 'Back',
      zoom: 'Zoom',
    ),
    sw: const _SongDetail(
      back: 'Rudi',
      zoom: 'Kuza',
    ),
  );

  // ===== COMMON MENU =====
  static _Menu get menu => _pick(
    fr: const _Menu(
      favorites: 'Mes favoris',
      aboutCredits: 'À propos & Crédits',
      supportUs: 'Nous soutenir',
    ),
    en: const _Menu(
      favorites: 'My Favorites',
      aboutCredits: 'About & Credits',
      supportUs: 'Support Us',
    ),
    sw: const _Menu(
      favorites: 'Vipendwa Vyangu',
      aboutCredits: 'Kuhusu & Sifa',
      supportUs: 'Tusaidie',
    ),
  );

  // ---- helper ----
  static T _pick<T>({required T fr, required T en, required T sw}) {
    switch (lang) {
      case AppLang.en:
        return en;
      case AppLang.sw:
        return sw;
      case AppLang.fr:
      default:
        return fr;
    }
  }
}

// ===== DATA CLASSES =====
class _Home {
  final String appName;
  final String tagline;
  final String openSongbook;
  final String aboutCredits;
  final String favorites;
  final String supportUs;
  final String languageFr;
  final String languageEn;
  final String languageSw;
  /// Legacy name kept for backward-compat.
  final String theme;
  /// Preferred field name going forward.
  final String themeLabel;

  const _Home({
    required this.appName,
    required this.tagline,
    required this.openSongbook,
    required this.aboutCredits,
    required this.favorites,
    required this.supportUs,
    required this.languageFr,
    required this.languageEn,
    required this.languageSw,
    required this.theme,
    required this.themeLabel,
  });
}

class _FavoritesPage {
  final String emptyTitle;
  final String emptyHint;
  const _FavoritesPage({
    required this.emptyTitle,
    required this.emptyHint,
  });
}

class _About {
  final String title;
  final String version;
  final String blurb;
  final String devHeader;
  final String devDesc;
  final String website;
  final String email;
  final String facebook;
  const _About({
    required this.title,
    required this.version,
    required this.blurb,
    required this.devHeader,
    required this.devDesc,
    required this.website,
    required this.email,
    required this.facebook,
  });
}

class _Support {
  final String title;
  final String p1;
  final String p2;
  final String thanks;
  final String donateHeader;
  final String donateText;
  final String donateMethodsHeader;
  final String airtel;
  final String illico;
  final String paypal;
  final String bank;
  final String shareHeader;
  final String shareText;
  final String shareCta;
  final String feedbackHeader;
  final String feedbackText;
  final String copyEmailCta;
  final String proposeHeader;
  final String proposeText;
  final String transparencyHeader;
  final String transparencyText;
  final String footerDev;
  final String footerSite;
  final String footerEmail;
  final String footerFb;
  const _Support({
    required this.title,
    required this.p1,
    required this.p2,
    required this.thanks,
    required this.donateHeader,
    required this.donateText,
    required this.donateMethodsHeader,
    required this.airtel,
    required this.illico,
    required this.paypal,
    required this.bank,
    required this.shareHeader,
    required this.shareText,
    required this.shareCta,
    required this.feedbackHeader,
    required this.feedbackText,
    required this.copyEmailCta,
    required this.proposeHeader,
    required this.proposeText,
    required this.transparencyHeader,
    required this.transparencyText,
    required this.footerDev,
    required this.footerSite,
    required this.footerEmail,
    required this.footerFb,
  });
}

class _SongList {
  final String title;
  final String searchHint;
  final String modeList;
  final String modeNumbers;
  final String footerDev;
  const _SongList({
    required this.title,
    required this.searchHint,
    required this.modeList,
    required this.modeNumbers,
    required this.footerDev,
  });
}

class _SongDetail {
  final String back;
  final String zoom;
  const _SongDetail({required this.back, required this.zoom});
}

class _Menu {
  final String favorites;
  final String aboutCredits;
  final String supportUs;
  const _Menu({
    required this.favorites,
    required this.aboutCredits,
    required this.supportUs,
  });
}
