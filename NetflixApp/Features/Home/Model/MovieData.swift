//
//  MovieData.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 30/04/2025.
//

import Foundation

struct MovieData: Identifiable {
    var id: UUID = UUID()
    var title: String
    var image: String
    var cover: String
    var desc: String
    var year: String
    var note: String
    var category: MovieCategory
    var progress: CGFloat
    var isMovie: Bool
    var season: Int
    var episode: Int
}

let allMovie: [MovieData] = [
    .init(title: "Dragon Ball Daima", image: "Dragon Ball Daima", cover: "dragon ball daima", desc: "Quelques mois après la défaite du monstre Boo, Son Goku et ses amis croient le monde débarrassé de la plus grande menace de l'univers. Mais à la suite d'une conspiration sournoise, ils se retrouvent mystérieusement réduits à une taille minuscule, bouleversant leur existence et leurs capacités de combat.", year: "2024", note: "", category: .continueWatching, progress: 0.50, isMovie: false, season: 1, episode: 3),
    
    .init(title: "Jurassic World", image: "Jurassic World", cover: "jurassic world", desc: "L'île Nublar accueille maintenant un parc thématique complètement fonctionnel sur les dinosaures, appelé Jurassic World. Après dix ans d'opération et un nombre de visiteurs en chute libre, une nouvelle attraction est créée dans le but d'attirer d'autres curieux, mais les résultats ne sont pas exactement ceux auxquels l'organisation s'attendait...", year: "2015", note: "78", category: .continueWatching, progress: 0.25, isMovie: true, season: 0, episode: 0),
    
    .init(title: "La Route d'El Dorado", image: "La Route d'El Dorado", cover: "la route d'el dorado", desc: "1519. Les Espagnols ne rêvent que d'une chose: atteindre l'Eldorado, légendaire contrée aux mille richesses située quelque part en Amérique du Sud. Tulio et Miguel, deux sympathiques fripouilles, décident de tenter l'aventure et traversent l'océan à bord d'une frêle embarcation. Après avoir chaviré, les deux amis atteignent une ile inconnue. Ils découvrent très vite qu'ils ont atteint l'Eldorado. Mais la fortune et le pouvoir ne vont-ils pas avoir raison de l'amitié qui les lie?", year: "2000", note: "66", category: .continueWatching, progress: 0.85, isMovie: true, season: 0, episode: 0),
    
    .init(title: "Naruto", image: "Naruto", cover: "naruto", desc: "Naruto est un jeune ninja du village de Konoha. Hôte du démon renard à neuf queues, une créature qui a attaqué le village par le passé, il est rejeté par les autres villageois. Son ambition est de devenir Hokage, le chef du village, afin de gagner le respect des habitants.", year: "2000", note: "", category: .continueWatching, progress: 0.37, isMovie: false, season: 3, episode: 22),
    
    .init(title: "One Piece", image: "One Piece", cover: "one piece", desc: "Monkey D. Luffy, un jeune aventurier qui a toujours rêvé d'une vie de liberté, quitte son village pour se lancer dans un périlleux voyage. Son objectif : devenir le roi des pirates en trouvant le légendaire trésor, le One Piece.", year: "2023", note: "95", category: .continueWatching, progress: 0.90, isMovie: false, season: 1, episode: 5),
    
    .init(title: "Spiderman No Way Home", image: "Spiderman No Way Home", cover: "No way home banner", desc: "Avec l'identité de Spiderman désormais révélée, celui-ci est démasqué et n'est plus en mesure de séparer sa vie normale en tant que Peter Parker des enjeux élevés d'être un superhéros. Lorsque Peter demande de l'aide au docteur Strange, les enjeux deviennent encore plus dangereux, l'obligeant à découvrir ce que signifie vraiment être Spiderman.", year: "2021", note: "98", category: .continueWatching, progress: 0.10, isMovie: true, season: 0, episode: 0),
    
        .init(title: "The Social Network", image: "The Social Network", cover: "", desc: "ne soirée bien arrosée d'octobre 2003. Mark Zuckerberg, un étudiant qui vient de se faire plaquer par sa petite amie, pirate le système informatique de l'Université de Harvard pour créer une base de données de toutes les filles du campus. Le succès est instantané : l'information se diffuse à la vitesse de l'éclair et le site devient viral, détruisant tout le système de Harvard et générant une controverse sur le campus. C'est pourtant à ce moment que naît ce qui deviendra Facebook.", year: "2010", note: "86", category: .myList, progress: 0, isMovie: true, season: 0, episode: 0),
    
    .init(title: "Gladiator", image: "Gladiator", cover: "gladiator", desc: "Le Général Maximus (Russel Crowe) compte bien retourner chez lui après avoir défait les barbares. L’Empereur Marc Aurèle (Richard Harris) est impressionné par celui qu’il considère comme son successeur. En effet, il ne veut surtout pas passer la main à son fils Commode (Joaquin Phoenix) qu’il juge inapte à gouverner pour de nombreuses raisons. Mais il n’en est pas certain que Maximus soit le bon candidat. En effet, ce dernier a déjà combattu des gladiateurs et il n’est pas certain qu’il ait les qualités requises pour diriger un empire.", year: "2000", note: "87", category: .myList, progress: 0, isMovie: true, season: 0, episode: 0),
    
    .init(title: "Jobs", image: "Jobs", cover: "jobs", desc: "Steve Jobs est célébré comme un créateur de génie dont les inventions ont révolutionné notre façon de vivre et de percevoir notre monde. Il est aussi connu comme l'un des chefs d'entreprise les plus charismatiques et les plus inspirants qui soient. Mais peu de gens connaissent l'homme derrière l'icône. De l'abandon de ses études universitaires au formidable succès de sa société, voici l'incroyable ascension de Steve Jobs, co-créateur d'Apple Inc.", year: "2013", note: "40", category: .myList, progress: 0, isMovie: true, season: 0, episode: 0),
    
    .init(title: "The Big Bang Theory", image: "The Big Bang Theory", cover: "tbbt", desc: "Leonard Hofstadter et Sheldon Cooper vivent en colocation à Pasadena, ville de l'agglomération de Los Angeles. Ce sont tous deux des physiciens surdoués, « geeks » de surcroît. C'est d'ailleurs autour de cela qu'est axée la majeure partie comique de la série. Ils partagent quasiment tout leur temps libre avec leurs deux amis Howard Wolowitz et Rajesh Koothrappali pour jouer à des jeux vidéo comme Halo, organiser un marathon de la saga Star Wars, jouer à des jeux de société comme le Boggle klingon ou de rôles tel que Donjons et Dragons, voire discuter de théories scientifiques très complexes.", year: "2008", note: "83", category: .myList, progress: 0, isMovie: false, season: 4, episode: 13),
    
    .init(title: "The Founder", image: "The Founder", cover: "founder3", desc: "En 1954, Raymond Ray Kroc vend des machines à milk-shake dans le Missouri quand une commande importante l'emmène en Californie, à San Bernardino. Il y fait alors la rencontre des frères Richard 'Dick' et Maurice 'Mac' McDonald. Ils sont les propriétaires et concepteurs d'un restaurant de restauration rapide révolutionnaire : McDonald's. Ils en ont fait le contre-modèle absolu du drive-in : rapide, efficace, peu coûteux, familial.", year: "2016", note: "79", category: .myList, progress: 0, isMovie: true, season: 0, episode: 0),
    
    .init(title: "The Intership", image: "The Intership", cover: "les stagiaires", desc: "Billy McMahon et Nick Campbell, deux vendeurs d'expérience, se retrouvent sans emploi du jour au lendemain après la faillite de leur entreprise. Bien qu'ils ne connaissent absolument rien à l'informatique, ils décident de postuler à un stage rémunéré chez Google et, à leur grande surprise, sont retenus. Cependant, une fois sur place, ils se retrouvent en compétition avec des génies de l'informatique fraîchement diplômés.", year: "2013", note: "52", category: .myList, progress: 0, isMovie: true, season: 0, episode: 0),
    
        .init(title: "Black Mirror", image: "Black-Mirror", cover: "Black_Mirror_logo", desc: "Dans un monde où tout le monde pédale afin de produire de l'énergie, une jeune femme veut tenter sa chance dans un télécrochet. Un ami l'appuie, utilisant des crédits dont il a hérité. Mais tout dérape avec des propositions graveleuses des gens de TV, jusqu'à ce que l'ami doive faire un choix moral…", year: "2012", note: "83", category: .netflixOriginal, progress: 0, isMovie: false, season: 2, episode: 6),
    
    .init(title: "House Of Cards", image: "House-Of-Cards", cover: "house of cards", desc: "Francis Underwood, dit « Frank », coordinateur de la majorité démocrate au Congrès américain et représentant de l'État de Caroline du Sud, célèbre l'élection du président Garret Walker, qu'il a contribué à faire élire de manière déterminante. En contrepartie, Walker s'engage à nommer Francis secrétaire d'État dans son cabinet, (l'équivalent du ministre des Affaires étrangères en France) . Néanmoins, peu avant l'investiture du président élu, la chef de cabinet, Linda Vasquez, lui annonce que Walker n'a pas l'intention d'honorer sa promesse.", year: "2013", note: "84", category: .netflixOriginal, progress: 0, isMovie: false, season: 1, episode: 9),
    
    .init(title: "Love Death Ro3ots", image: "Love-Death-Ro3ots", cover: "lovedeathrobots", desc: "Créatures terrifiantes, méchantes surprises et comédie noire convergent dans cette anthologie d'animation pour adultes présentée par Tim Miller et David Fincher.", year: "2019", note: "86", category: .netflixOriginal, progress: 0, isMovie: false, season: 2, episode: 4),
    
    .init(title: "Squid Games", image: "Squid-Games", cover: "Netflix_SquidGame", desc: "456 personnes, qui ont toutes des difficultés financières, sont invitées à prendre part à une mystérieuse compétition de survie qu'elles ne peuvent pas quitter d'elles-mêmes, dans des locaux situés sur une île dont l'emplacement est tenu secret. Participant à une série de jeux à première vue enfantins, elles risquent leur vie pour gagner jusqu'à 45,6 milliards de wons", year: "2021", note: "84", category: .netflixOriginal, progress: 0, isMovie: false, season: 2, episode: 1),
    
    .init(title: "Stranger Things", image: "Stranger-Things", cover: "Netflix_StrangerThings", desc: "Un soir de novembre 1983 dans la ville américaine fictive d'Hawkins en Indiana, le jeune Will Byers, âgé de douze ans, disparaît brusquement sans laisser de traces, hormis son vélo. Plusieurs personnages vont alors tenter de le retrouver : sa mère Joyce, ses amis : Lucas Sinclair, Dustin Henderson et Mike Wheeler, guidés par la mystérieuse Eleven, une jeune fille ayant des pouvoirs psychiques, ainsi que le chef de la police Jim Hopper.", year: "2016", note: "90", category: .netflixOriginal, progress: 0, isMovie: false, season: 3, episode: 5),
    
    .init(title: "Wednesday", image: "Wednesday", cover: "mercredi", desc: "Mercredi Addams est envoyée par ses parents, Gomez et Morticia, au sein de la Nevermore Academy, à Jericho dans le Vermont, après avoir été une nouvelle fois expulsée d'un lycée. Nevermore est un établissement pour enfants particuliers, dirigé d'une main de fer par Larissa Weems, l'ancienne colocataire de Morticia lorsque toutes deux y étaient étudiantes. Mercredi doit alors appréhender cette nouvelle vie, tout en enquêtant sur une série de meurtres qui terrorisent Jericho et en essayant de maîtriser les visions qu'elle a depuis quelques mois.", year: "2022", note: "86", category: .netflixOriginal, progress: 0, isMovie: false, season: 1, episode: 1)
]

enum MovieCategory {
    case continueWatching
    case myList
    case netflixOriginal
}
