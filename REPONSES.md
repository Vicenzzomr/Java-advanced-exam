# Partie I

*juste le premier commit pour test*

1. Le volatile sert à empêcher la JVM et le processeur de faire du "réordonnancement d'instructions" pour optimiser le code. Sans ça, un thread pourrait allouer la mémoire au GameServer et l'assigner à l'instance avant même que le constructeur ait fini de s'exécuter. Du coup, un autre thread pourrait arriver, voir que instance != null, et essayer d'utiliser un serveur "à moitié construit", ce qui ferait tout planter.

2. 
L'alternative la plus simple (et recommandée par le bouquin Effective Java) est d'utiliser un Enum pour créer le Singleton (ex: public enum GameServer { INSTANCE; }). C'est préférable parce que c'est Java lui-même qui garantit la thread-safety au moment du chargement de la classe en mémoire. En plus, le code est beaucoup plus court et ça protège nativement contre la désérialisation ou l'instanciation forcée via la réflexion (contrairement au constructeur privé classique).

3. 
Un if/else (ou un gros switch) centralise toute la logique au même endroit : si on a 10 états et 15 actions, la classe devient un code spaghetti monstrueux. Le pattern State utilise le polymorphisme : chaque état est une classe séparée qui porte sa propre logique.

