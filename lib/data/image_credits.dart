/// Auteur et licence d’une image de Wikimedia Commons (réduite pour l’appli).
class ImageCredit {
  const ImageCredit({
    required this.author,
    required this.license,
    required this.pageUrl,
    this.licenseUrl,
  });

  final String author;
  final String license;
  final String pageUrl;
  final String? licenseUrl;
}

const imageCredits = <String, ImageCredit>{
  'assets/images/pharaon_sekhmket.webp': ImageCredit(
    author: 'Benno Rothenberg',
    license: 'CC BY 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/4.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Sekhemkhet_cropped.jpg',
  ),
  'assets/images/pharaon_menkaure.webp': ImageCredit(
    author: 'Iry-Hor',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Menkaura_Bust_Closeup.jpg',
  ),
  'assets/images/pharaon_tiyi.webp': ImageCredit(
    author: 'Einsamer Schütze',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:%C3%84gyptisches_Museum_Berlin_027_detail_01.jpg',
  ),
  'assets/images/pharaon_nefertiti.webp': ImageCredit(
    author: 'Philip Pikart',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Nofretete_Neues_Museum.jpg',
  ),
  'assets/images/pharaon_merenre1.webp': ImageCredit(
    author: 'Rudolf Anthes (1896 - 1985)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Merenre_Hatnub_(Nemtyemsaf).png',
  ),
  'assets/images/pharaon_mentouhotep2.webp': ImageCredit(
    author: 'Richard Mortel',
    license: 'CC BY 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Statue_of_Montuhotep_from_Deir_al-Bahri,_11th_Dynasty,_2065-2014_BCE;_Egyptian_Museum,_Cairo_(3).jpg',
  ),
  'assets/images/pharaon_amenemhat1.webp': ImageCredit(
    author: 'Metropolitan Museum of Art',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Amenemhat_I_cropped.jpg',
  ),
  'assets/images/pharaon_senousret1.webp': ImageCredit(
    author: 'W. M. Flinders Petrie (1853-1942)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Statue_Senusret_I_Petrie_(cropped).jpg',
  ),
  'assets/images/pharaon_senousret3.webp': ImageCredit(
    author: 'ArchaiOptix',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Portrait_head_of_pharaoh_Sesostris-Senusret_III_from_a_sphinx_statue_02_(cropped).jpg',
  ),
  'assets/images/pharaon_sobekneferou.webp': ImageCredit(
    author: 'Hedwig Fechheimer, 1914',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:HD_Statue_of_Sobekneferu_(Berlin_Egyptian_Museum_14475).jpg',
  ),
  'assets/images/pharaon_ahmosis1.webp': ImageCredit(
    author: 'anonymous',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Head_of_Ahmose_I_MET_DP140854.jpg',
  ),
  'assets/images/pharaon_amenhotep3.webp': ImageCredit(
    author: 'A. Parrot',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Colossal_Amenhotep_III_British_Museum.jpg',
  ),
  'assets/images/pharaon_meneptah.webp': ImageCredit(
    author: 'Hyspaosines',
    license: 'CC BY 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Ramses_and_the_Pharaohs%27_Gold,_London_2026-03-06_-_149_(cropped).jpg',
  ),
  'assets/images/pharaon_nefertari.webp': ImageCredit(
    author: 'Martin Doudoroff',
    license: 'CC BY 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Tomb_of_Nefertari_(52785688763).jpg',
  ),
  'assets/images/pharaon_sheshonq1.webp': ImageCredit(
    author: 'Ippolito Rosellini (1800-1843)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Shoshenq_I_by_Rosellini.jpg',
  ),
  'assets/images/pharaon_taharqa.webp': ImageCredit(
    author: 'Tangopaso',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Taharqa,_Louvre_Museum.jpg',
  ),
  'assets/images/pharaon_taousert.webp': ImageCredit(
    author: 'Scan by NYPL',
    license: 'domaine public',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Tausret.png',
  ),
  'assets/images/pharaon_ptolemee1.webp': ImageCredit(
    author: 'Marie-Lan Nguyen',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Ptolemy_I_Soter_Louvre_Ma849_A.jpg',
  ),
  'assets/images/pharaon_shepseskaf.webp': ImageCredit(
    author: 'Bruce Allardice',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Giza_Pyramid_Complex_of_Menkaure_(Mycerinus)_IV_Dyn_Valley_Temple_relief_of_Shepseskaf_alabaster_(1e)_(55279997402)_(cropped).jpg',
  ),
  'assets/images/pharaon_ounas.webp': ImageCredit(
    author: 'Auteur inconnu',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:King_unas_of_egypt_being_suckled_by_a_unknown_goddess.jpg',
  ),
  'assets/images/pharaon_amenemhat3.webp': ImageCredit(
    author: 'sailko',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Amenemhet_III,_basalto,_seconda_met%C3%A0_del_XIX_sec._ac._01_(cropped).JPG',
  ),
  'assets/images/pharaon_amenhotep1.webp': ImageCredit(
    author: 'Museo Egizio, Turin',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Cult_statue_of_Amenhotep_I,_limestone_-_Museo_Egizio_Turin_C_1372_p02.jpg',
  ),
  'assets/images/pharaon_thoutmosis1.webp': ImageCredit(
    author: 'Gary Todd from Xinzheng, China',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Egyptian_Sandstone_Head_of_Thutmose_I,_Karnak_(Thebes),_18th_Dynasty_(35727582483).jpg',
  ),
  'assets/images/pharaon_thoutmosis2.webp': ImageCredit(
    author: 'Wmpearl, JMCC1',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Stone_block_with_relief_at_Karnak_Temple_Thutmosis_II.jpg',
  ),
  'assets/images/pharaon_horemheb.webp': ImageCredit(
    author: 'Captmondo',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:StatueOfHoremhebAndTheGodHorus-DetailOfHoremheb01_KunsthistorischesMuseum_Nov13-10.jpg',
  ),
  'assets/images/pharaon_ramses1.webp': ImageCredit(
    author: 'Diego Delso',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Tumba_de_Rams%C3%A9s_I,_Valle_de_las_Reyes_(cropped).jpg',
  ),
  'assets/images/pharaon_seti2.webp': ImageCredit(
    author: 'Museo Egizio, Turin',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Schiaparelli%27s_excavations_-_Ashmunein,_Excavation_area,_Temple_of_Amun_(and_Thoth),_1909,_photo_10_of_16_-_Archivio_fotografico_Museo_Egizio,_Turin_C00905.jpg',
  ),
  'assets/images/pharaon_siptah.webp': ImageCredit(
    author: 'John D. Croft',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'http://creativecommons.org/licenses/by-sa/3.0/',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Siptah.jpg',
  ),
  'assets/images/pharaon_ramses4.webp': ImageCredit(
    author: 'Refrain (Wikipédia en chinois)',
    license: 'CC BY-SA 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/2.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:M-Ramses_IV.jpg',
  ),
  'assets/images/pharaon_ramses6.webp': ImageCredit(
    author: 'CaptMondo',
    license: 'CC BY 2.5',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.5',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:RamassesVIFragmentarySarcophagusHead-BritishMuseum-August19-08.jpg',
  ),
  'assets/images/pharaon_osorkon2.webp': ImageCredit(
    author: 'Auteur inconnu',
    license: 'domaine public',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Egypte_louvre_066.jpg',
  ),
  'assets/images/pharaon_nekaw2.webp': ImageCredit(
    author: 'Keith Schengili-Roberts',
    license: 'CC BY 2.5',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.5',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Necho-KnellingStatue_BrooklynMuseum.png',
  ),
  'assets/images/pharaon_ahmosis2.webp': ImageCredit(
    author: 'Osama Shukir Muhammed Amin FRCP(Glasg)',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Head_of_Amasis_II,_c._550_BCE._From_Egypt._Neues_Museum,_Berlin,_Germany.jpg',
  ),
  'assets/images/pharaon_ptolemee2.webp': ImageCredit(
    author: 'Marie-Lan Nguyen',
    license: 'CC BY 2.5',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.5',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Ptolemy_II_MAN_Napoli_Inv5600.jpg',
  ),
  'assets/images/pharaon_ptolemee3.webp': ImageCredit(
    author: 'Didier Descouens',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:(Venice)_Ancient_Roman_busts_in_the_Museo_archeologico_nazionale_-_Ptolemy_III_Euergetes.jpg',
  ),
  'assets/images/pharaon_ptolemee5.webp': ImageCredit(
    author: 'ArchaiOptix',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Egypt_-_king_Ptolemaios_V_-_204-203_BC_-_gold_oktadrachm_-_bust_of_Ptolemaios_V_-_cornucopiae_-_Berlin_MK_AM_18203067.jpg',
  ),
  'assets/images/pharaon_intef2.webp': ImageCredit(
    author: 'Metropolitan Museum of Art',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Stela_of_King_Intef_II_Wahankh_MET_13.182.3_detail.jpg',
  ),
  'assets/images/pharaon_intef3.webp': ImageCredit(
    author: 'Roland Unger',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Intef_III_cropped.jpg',
  ),
  'assets/images/pharaon_kamose.webp': ImageCredit(
    author: 'Merja Attia',
    license: 'CC BY-SA 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/2.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Coffin_of_King_Kamose_2017.jpg',
  ),
  'assets/images/pharaon_ai.webp': ImageCredit(
    author: 'Diego Delso',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Ay_detail_in_KV62_-_Opening_of_the_Mouth_for_Tutankhamun_(cropped).jpeg',
  ),
  'assets/images/pharaon_ramses7.webp': ImageCredit(
    author: 'Karl Richard Lepsius (1810-84)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Tomb_KV1_Ramesses_VII_Lepsius.jpg',
  ),
  'assets/images/pharaon_ramses9.webp': ImageCredit(
    author: 'Esimpson2',
    license: 'domaine public',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Ramesses9.jpg',
  ),
  'assets/images/pharaon_smendes.webp': ImageCredit(
    author: 'Metropolitan Museum of Art, New York',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Canopic_Smendes_Met.jpg',
  ),
  'assets/images/pharaon_psousennes1.webp': ImageCredit(
    author: 'Tjflex2 or (Craig Elliott)',
    license: 'CC BY-SA 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/2.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Psusennes_I%27s_Funerary_Mask_in_2012_(cropped).jpg',
  ),
  'assets/images/pharaon_takelot2.webp': ImageCredit(
    author: 'Karl Richard Lepsius (1810-84)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Relief_Takelot_II_Lepsius.jpg',
  ),
  'assets/images/pharaon_piy.webp': ImageCredit(
    author: 'Auguste Mariette (1821-1881)',
    license: 'domaine public',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Stele_Piye_Mariette.jpg',
  ),
  'assets/images/pharaon_shabaka.webp': ImageCredit(
    author: 'woodsboy2011',
    license: 'CC BY-SA 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/2.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Shabaqa_Sphinx_Head_002.jpg',
  ),
  'assets/images/pharaon_aspelta.webp': ImageCredit(
    author: 'Jean-Pierre Dalbéra',
    license: 'CC BY 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Aspelta_statue_reconstruction,_with_Egyptian_headdress.jpg',
  ),
  'assets/images/pharaon_cambyse2.webp': ImageCredit(
    author: 'Jona Lendering',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Stela_Cambyses_Apis_closeup.jpg',
  ),
  'assets/images/pharaon_darius1.webp': ImageCredit(
    author: 'Rumlu',
    license: 'domaine public',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Darius_I.jpg',
  ),
  'assets/images/pharaon_artaxerxes3.webp': ImageCredit(
    author: 'AR VLD',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Rock_relief_of_Artaxerxes_III_in_Persepolis.jpg',
  ),
  'assets/images/pharaon_nectanebo1.webp': ImageCredit(
    author: 'Marco Prins',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Nectanebo_I_with_khepresh_crown.jpg',
  ),
  'assets/images/pharaon_nectanebo2.webp': ImageCredit(
    author: 'Rama',
    license: 'CC BY-SA 2.0 fr',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/2.0/fr/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Head_of_Nectanebo_II-MBA_Lyon_H1701-IMG_0204.jpg',
  ),
  'assets/images/pharaon_berenice2.webp': ImageCredit(
    author: 'Bibliothèque nationale de France',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Monnaie_-_Octodrachme,_Or,_Incertain,_%C3%89gypte,_Ptol%C3%A9m%C3%A9e_IV_Philopator_-_btv1b11318685m_(1_of_2).jpg',
  ),
  'assets/images/pharaon_arsinoe2.webp': ImageCredit(
    author: 'PHGCOM',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:ArsinoeII.jpg',
  ),
  'assets/images/pharaon_ptolemee6.webp': ImageCredit(
    author: 'Auteur inconnu',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Ring_with_engraved_portrait_of_Ptolemy_VI_Philometor_(3rd%E2%80%932nd_century_BCE)_-_2009.jpg',
  ),
  'assets/images/pharaon_ptolemee8.webp': ImageCredit(
    author: 'Olaf Tausch',
    license: 'CC BY 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Edfu_Tempel_42-2_(Ptolemy).jpg',
  ),
  'assets/images/pharaon_cleopatre2.webp': ImageCredit(
    author: 'Egyptian Greek',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Egyptian_-_Intaglio_Portrait_of_Cleopatra_II_-_Walters_421319.jpg',
  ),
  'assets/images/pharaon_cleopatre3.webp': ImageCredit(
    author: 'Rémih, ISa1, AnnekeBart',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'http://creativecommons.org/licenses/by-sa/3.0/',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Cleopatra-III-at-Kom-Ombo.jpg',
  ),
  'assets/images/pharaon_ptolemee12.webp': ImageCredit(
    author: 'Marie-Lan Nguyen',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Ptolemy_XII_Auletes_Louvre_Ma3449.jpg',
  ),
  'assets/images/pharaon_nynetjer.webp': ImageCredit(
    author: 'Rijksmuseum van Oudheden, Leiden',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Statue_of_Ninetjer_Rijksmuseum_van_Oudheden_03_(cropped).jpg',
  ),
  'assets/images/pharaon_khasekhemwy.webp': ImageCredit(
    author: 'Udimu',
    license: 'CC BY 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/3.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Khasekhem_oxford2.jpg',
  ),
  'assets/images/pharaon_sahure.webp': ImageCredit(
    author: 'Metropolitan Museum of Art',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:King_Sahure_and_a_Nome_God_MET_DP-1691-04.jpg',
  ),
  'assets/images/pharaon_neferirkare.webp': ImageCredit(
    author: 'Ludwig Borchardt, 1863-1938',
    license: 'domaine public',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Neferirkare_Kakai.png',
  ),
  'assets/images/pharaon_amenemhat2.webp': ImageCredit(
    author: 'Juan R. Lazaro',
    license: 'CC BY 2.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Amenemhat_II.jpg',
  ),
  'assets/images/pharaon_senousret2.webp': ImageCredit(
    author: 'ArchaiOptix',
    license: 'CC BY-SA 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Upper_part_of_portrait_statue_of_pharaoh_Sesostris_II_with_nemes_and_ritual_beard_01_(cropped).jpg',
  ),
  'assets/images/pharaon_neferhotep1.webp': ImageCredit(
    author: 'Khruner',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Neferhotep_KS_1799_01c.JPG',
  ),
  'assets/images/pharaon_amenhotep2.webp': ImageCredit(
    author: 'Museo Egizio, Turin',
    license: 'CC0',
    licenseUrl: 'http://creativecommons.org/publicdomain/zero/1.0/deed.en',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Statua_di_Amenhotep_II_che_presenta_due_vasi_-_Museo_Egizio_Torino_C_1375_f05_(cropped).jpg',
  ),
  'assets/images/pharaon_thoutmosis4.webp': ImageCredit(
    author: 'Iry-Hor',
    license: 'CC BY-SA 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0',
    pageUrl: 'https://commons.wikimedia.org/wiki/File:Thutmosis_IV.jpg',
  ),
  'assets/images/pharaon_psousennes2.webp': ImageCredit(
    author: 'Georges Legrain (1865-1917)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Statue_CG42192_legrain.jpg',
  ),
  'assets/images/pharaon_amyrtaeus.webp': ImageCredit(
    author: 'Eduard Sachau (1845 - 1930)',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Amyrtaios_aramaic_papyrus_Sachau.png',
  ),
  'assets/images/pharaon_ptolemee4.webp': ImageCredit(
    author: 'Auteur inconnu',
    license: 'domaine public',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:Octadrachm_Ptolemy_IV_BM_CMBMC33.jpg',
  ),
  'assets/images/pharaon_semerkhet.webp': ImageCredit(
    author: 'CaptMondo',
    license: 'CC BY 2.5',
    licenseUrl: 'https://creativecommons.org/licenses/by/2.5',
    pageUrl:
        'https://commons.wikimedia.org/wiki/File:SemerkhetIvoryLabel-BritishMuseum-August19-08.jpg',
  ),
};
