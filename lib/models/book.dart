class Book {
  String title;
  String author;
  String description;
  int pages;
  int publicationYear;
  String? imageUrl;
  bool isFavorite;

  Book({
    required this.title,
    required this.author,
    required this.description,
    required this.pages,
    required this.publicationYear,
    this.imageUrl,
    this.isFavorite = false,
  });

  static List<Book> ALL_BOOKS = [
    Book(
      title: "Le Petit Prince",
      author: "Antoine de Saint-Exupéry",
      description: "Le Petit Prince est un conte philosophique qui raconte l'histoire d'un jeune prince vivant sur une petite planète appelée l'astéroïde B612. Un jour, il décide de quitter sa planète pour découvrir d'autres mondes et rencontrer différentes personnes. Au cours de son voyage, il fait la connaissance d'un roi, d'un vaniteux, d'un businessman et d'un renard. Chaque rencontre lui permet de découvrir une nouvelle façon de comprendre la vie, les relations humaines et les sentiments. À travers ses aventures, le livre aborde des thèmes profonds comme l'amitié, l'amour, la solitude, la responsabilité et l'importance de voir avec le cœur plutôt qu'avec les yeux.",
      pages: 96,
      publicationYear: 1943,
      imageUrl: "assets/images/petit_prince.jpg",
    ),
    Book(
      title: "L'Étranger",
      author: "Albert Camus",
      description: "L'Étranger raconte l'histoire de Meursault, un homme qui mène une vie simple à Alger et qui semble indifférent aux émotions et aux conventions sociales. Après la mort de sa mère, il reprend rapidement ses habitudes quotidiennes sans manifester la tristesse attendue par la société. Un événement dramatique sur une plage va bouleverser son existence et le conduire devant la justice. Pendant son procès, les juges s'intéressent autant à son comportement et à son absence apparente de sentiments qu'à son acte. À travers ce roman, Albert Camus explore l'absurdité de l'existence, la liberté individuelle, la mort et le conflit entre l'individu et les attentes de la société.",
      pages: 159,
      publicationYear: 1942,
      imageUrl: "assets/images/etranger.jpg",
    ),
    Book(
      title: "Les Misérables",
      author: "Victor Hugo",
      description: "Les Misérables est un grand roman social qui se déroule dans la France du XIXe siècle. Il raconte principalement l'histoire de Jean Valjean, un ancien prisonnier qui tente de reconstruire sa vie après avoir passé de nombreuses années en prison pour avoir volé du pain. Malgré son désir de devenir un homme honnête, il est poursuivi par l'inspecteur Javert. Au cours de son parcours, il rencontre Fantine, une femme pauvre qui lui confie sa fille Cosette. Jean Valjean décide alors de protéger et d'élever cette enfant. Le roman présente également les difficultés des classes populaires, les injustices sociales, les révolutions, l'amour et le sacrifice. Victor Hugo montre comment la bonté, la compassion et le pardon peuvent transformer une personne.",
      pages: 1488,
      publicationYear: 1862,
      imageUrl: "assets/images/miserables.jpg",
    ),
    Book(
      title: "Le Comte de Monte-Cristo",
      author: "Alexandre Dumas",
      description: "Edmond Dantès est un jeune marin honnête qui semble avoir un avenir prometteur. Il doit bientôt se marier avec Mercédès et obtenir une promotion professionnelle. Cependant, des personnes jalouses organisent un complot contre lui et le font emprisonner injustement au château d'If. Après de longues années de détention, il rencontre un autre prisonnier qui lui révèle l'existence d'un immense trésor caché sur l'île de Monte-Cristo. Après son évasion, Edmond découvre ce trésor et adopte une nouvelle identité : le comte de Monte-Cristo. Il décide de retrouver ceux qui ont détruit sa vie. Ce roman d'aventure explore la trahison, la vengeance, la justice, la patience et les limites du pouvoir humain.",
      pages: 1243,
      publicationYear: 1844,
      imageUrl: "assets/images/Le Comte de Monte-Cristo.jpg",
    ),
    Book(
      title: "Notre-Dame de Paris",
      author: "Victor Hugo",
      description: "L'histoire se déroule dans le Paris du XVe siècle, autour de la célèbre cathédrale Notre-Dame. Le roman présente plusieurs personnages dont Esmeralda, une jeune danseuse, Quasimodo, le sonneur de cloches déformé physiquement, et Claude Frollo, un religieux tourmenté par ses sentiments. Quasimodo vit isolé dans la cathédrale et subit le rejet de la société à cause de son apparence. Lorsqu'il rencontre Esmeralda, il découvre l'amour et la compassion. Mais les passions, les préjugés et les injustices conduisent les personnages vers un destin tragique. Victor Hugo décrit également la vie du peuple parisien, l'architecture médiévale et les inégalités sociales.",
      pages: 940,
      publicationYear: 1831,
      imageUrl: "assets/images/Notre-Dame de Paris.jpg",
    ),
    Book(
      title: "Madame Bovary",
      author: "Gustave Flaubert",
      description: "Emma Bovary est une jeune femme qui rêve d'une vie romantique, luxueuse et pleine d'aventures. Après son mariage avec Charles Bovary, un médecin de campagne, elle découvre progressivement que sa vie quotidienne ne correspond pas aux histoires passionnées qu'elle a lues dans les romans. Insatisfaite de son existence, elle recherche le bonheur dans les relations amoureuses, les dépenses excessives et les rêves de richesse. Ses décisions l'entraînent progressivement dans une situation financière et personnelle difficile. Gustave Flaubert présente avec précision les contradictions entre les rêves et la réalité, les conventions sociales, l'ennui et les conséquences des illusions.",
      pages: 494,
      publicationYear: 1857,
      imageUrl: "assets/images/Madame Bovary.jpg",
    ),
    Book(
      title: "Le Rouge et le Noir",
      author: "Stendhal",
      description: "Julien Sorel est un jeune homme intelligent et ambitieux issu d'une famille modeste. Il souhaite dépasser sa condition sociale et réussir dans une société dominée par les privilèges et les différences de classe. Grâce à son intelligence et à ses connaissances, il obtient une place comme précepteur dans la maison du maire de Verrières. Son ambition le conduit ensuite dans différents milieux sociaux où il tente de construire son avenir. Cependant, ses sentiments amoureux et ses choix personnels compliquent son ascension. Le roman analyse l'ambition, l'hypocrisie sociale, la passion, le pouvoir et les difficultés rencontrées par les individus qui cherchent à changer leur destin.",
      pages: 576,
      publicationYear: 1830,
      imageUrl: "assets/images/Le Rouge et le Noir.jpg",
    ),
    Book(
      title: "Germinal",
      author: "Émile Zola",
      description: "Germinal raconte la vie difficile des mineurs dans le nord de la France au XIXe siècle. Étienne Lantier, un jeune ouvrier sans emploi, arrive dans une région minière et découvre les conditions de travail dangereuses et les salaires insuffisants des travailleurs. En partageant leur quotidien, il comprend leur souffrance et commence à défendre leurs droits. Les tensions entre les ouvriers et les propriétaires des mines augmentent progressivement jusqu'à provoquer une grande grève. Émile Zola décrit la pauvreté, l'exploitation économique, la solidarité et la lutte pour la dignité humaine. Ce roman offre une représentation puissante des conflits sociaux et des inégalités de l'époque industrielle.",
      pages: 592,
      publicationYear: 1885,
      imageUrl: "assets/images/Germinal.jpg",
    ),
    Book(
      title: "Candide",
      author: "Voltaire",
      description: "Candide est un jeune homme naïf qui grandit dans un château où son professeur Pangloss lui enseigne que tout arrive pour le mieux dans le meilleur des mondes possibles. Après avoir été expulsé du château, Candide commence un long voyage à travers différents pays. Il découvre la guerre, les catastrophes naturelles, l'intolérance religieuse, l'injustice et la souffrance humaine. Malgré les nombreuses difficultés, il continue à chercher le bonheur et à comprendre le fonctionnement du monde. À travers l'humour, l'ironie et les aventures de son personnage, Voltaire critique l'optimisme excessif, les abus de pouvoir et les idées qui empêchent les hommes de réfléchir librement.",
      pages: 144,
      publicationYear: 1759,
      imageUrl: "assets/images/Candide.jpg",
    ),
    Book(
      title: "L'Avare",
      author: "Molière",
      description: "Harpagon est un homme extrêmement riche mais obsédé par l'argent et la peur de perdre sa fortune. Il contrôle toutes les dépenses de sa maison et refuse de faire confiance aux personnes qui l'entourent. Ses enfants, Cléante et Élise, souhaitent vivre librement et choisir eux-mêmes leurs futurs époux. Cependant, Harpagon veut organiser leurs mariages selon ses propres intérêts financiers. Les conflits familiaux se multiplient à cause de son avarice et de son comportement autoritaire. À travers cette comédie, Molière utilise le rire et les situations absurdes pour critiquer la cupidité, l'égoïsme et l'obsession de l'argent.",
      pages: 128,
      publicationYear: 1668,
      imageUrl: "assets/images/L'Avare.jpg",
    ),
    Book(
      title: "Les Fleurs du mal",
      author: "Charles Baudelaire",
      description: "Les Fleurs du mal est un recueil de poèmes qui explore les émotions humaines, la beauté, la souffrance, le temps et la recherche de l'idéal. Charles Baudelaire présente un univers dans lequel le poète est partagé entre le désir d'échapper à la réalité et le poids de l'ennui, de la solitude et de la mélancolie. Les textes évoquent également la ville moderne, l'amour, la mort et les contradictions de l'existence. À travers des images poétiques originales et un langage riche, l'auteur transforme les expériences quotidiennes en réflexions artistiques et philosophiques. Cette œuvre occupe une place importante dans l'histoire de la poésie française.",
      pages: 320,
      publicationYear: 1857,
      imageUrl: "assets/images/Les Fleurs du mal.jpg",
    ),
    Book(
      title: "1984",
      author: "George Orwell",
      description: "1984 est un roman dystopique qui imagine une société totalitaire dans laquelle le gouvernement contrôle presque tous les aspects de la vie des citoyens. Winston Smith travaille dans une administration chargée de modifier les documents historiques afin de correspondre à la version officielle du pouvoir. La population est constamment surveillée et doit obéir au Parti ainsi qu'à son chef symbolique, Big Brother. Winston commence progressivement à remettre en question ce système et cherche à préserver sa liberté de pensée. Le roman examine les dangers de la propagande, de la manipulation de l'information, de la surveillance et de la suppression des libertés individuelles.",
      pages: 328,
      publicationYear: 1949,
      imageUrl: "assets/images/1984.jpg",
    ),
    Book(
      title: "L'Alchimiste",
      author: "Paulo Coelho",
      description: "Santiago est un jeune berger andalou qui fait un rêve récurrent à propos d'un trésor caché près des pyramides d'Égypte. Encouragé par plusieurs rencontres, il décide de quitter sa vie habituelle pour entreprendre un long voyage à la recherche de ce trésor. Sur son chemin, il rencontre différentes personnes qui lui transmettent des leçons sur la confiance, le courage, l'amour et la connaissance de soi. Son aventure devient progressivement une quête intérieure qui lui permet de comprendre ses véritables aspirations. Le roman invite le lecteur à réfléchir sur les rêves personnels, les choix de vie et l'importance de poursuivre ses objectifs malgré les obstacles.",
      pages: 208,
      publicationYear: 1988,
      imageUrl: "assets/images/L'Alchimiste.jpg",
    ),
    Book(
      title: "Harry Potter à l'école des sorciers",
      author: "J.K. Rowling",
      description: "Harry Potter est un jeune garçon qui vit difficilement chez sa tante et son oncle, sans connaître la véritable histoire de ses parents. Le jour de ses onze ans, il reçoit une lettre qui lui révèle qu'il est un sorcier et qu'il est accepté à l'école de magie de Poudlard. Il découvre alors un monde extraordinaire rempli de sorts, de créatures fantastiques et de mystères. Avec ses nouveaux amis Ron et Hermione, il apprend à maîtriser ses pouvoirs et découvre progressivement les secrets de son passé. Cette histoire aborde l'amitié, le courage, l'identité, la loyauté et la lutte entre le bien et le mal.",
      pages: 320,
      publicationYear: 1997,
      imageUrl: "assets/images/Harry Potter à l'école des sorciers.jpg",
    ),
    Book(
      title: "L'Île mystérieuse",
      author: "Jules Verne",
      description: "Pendant la guerre de Sécession, cinq prisonniers réussissent à s'échapper en ballon et se retrouvent sur une île inconnue au milieu de l'océan Pacifique. Isolés de toute civilisation, ils doivent utiliser leurs connaissances scientifiques, leur intelligence et leur esprit d'équipe pour survivre. Sous la direction de l'ingénieur Cyrus Smith, ils construisent un abri, fabriquent des outils et organisent progressivement une nouvelle vie. Pourtant, des événements étranges semblent indiquer qu'une présence mystérieuse les aide dans leurs difficultés. Jules Verne associe aventure, science, exploration et réflexion sur la coopération humaine.",
      pages: 672,
      publicationYear: 1874,
      imageUrl: "assets/images/L'Île mystérieuse.jpg",
    ),
    Book(
      title: "La Peste",
      author: "Albert Camus",
      description: "Le roman se déroule dans la ville d'Oran, où une épidémie de peste apparaît progressivement et provoque une situation de crise. Les autorités décident de fermer la ville, isolant les habitants du reste du monde. Le docteur Bernard Rieux et plusieurs autres personnages tentent de lutter contre la maladie et d'aider les personnes touchées. Chacun réagit différemment face à la peur, à la séparation et à l'incertitude. À travers cette situation exceptionnelle, Albert Camus explore la solidarité, la responsabilité, la souffrance, le courage et la capacité des êtres humains à résister ensemble face à une catastrophe.",
      pages: 352,
      publicationYear: 1947,
      imageUrl: "assets/images/La Peste.jpg",
    ),
  ];
}