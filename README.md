# Task CLI — Application de gestion de tâches en Dart

Une application en ligne de commande (CLI) complète développée en Dart pur, permettant de gérer des tâches avec persistance JSON et tests unitaires.

---

## 📌 Fonctionnalités

- **Ajout de tâches** avec titre, priorité (`low`, `medium`, `high`), date limite optionnelle et statut d'urgence.
- **Listing des tâches** avec tri par **priorité** (par défaut) ou par **date d'échéance** (`--sort-date`).
- **Marquer une tâche comme terminée** via son identifiant unique.
- **Suppression de tâche** par ID.
- **Persistance locale** dans un fichier JSON (`tasks.json`).

---

## 🏗️ Architecture et Exigences Techniques

L'application respecte les principes orientés objet (POO) et les bonnes pratiques Dart :

- **Classes abstraites et héritage** : `Task` (abstraite) est déclinée en `BasicTask` et `UrgentTask` (avec gestion des avertissements d'échéance proche).
- **Interfaces** : Implémentation des contrats `Identifiable` et `JsonSerializable`.
- **Génériques** : `Repository<T extends Identifiable>` pour abstraction de la couche de données.
- **Exceptions personnalisées** : Hiérarchie de `TaskException` (`EmptyTitleException`, `TaskNotFoundException`, `InvalidPriorityException`, `InvalidDateFormatException`).
- **Tests unitaires** : Couverture complète des modèles et services via le package `test`.

---

## 🚀 Installation & Prérequis

### Prérequis
- [Dart SDK](https://dart.dev/get-dart) `3.0.0` ou supérieur.

### Installation

1. Cloner le dépôt GitHub :
   ```bash
   git clone <URL_DE_TON_REPO>
   cd task_cli
Récupérer les dépendances :

Bash
dart pub get
💻 Utilisation (Commandes CLI)
1. Ajouter une tâche
Bash
# Tâche classique
dart run bin/main.dart add "Acheter du pain" --priority low

# Tâche avec date d'échéance et priorité haute
dart run bin/main.dart add "Rendre le projet Dart" --priority high --due 2026-08-15

# Tâche urgente
dart run bin/main.dart add "Payer la facture" --priority high --due 2026-08-10 --urgent
2. Lister les tâches
Bash
# Tri par priorité (par défaut : high -> medium -> low)
dart run bin/main.dart list

# Tri par date d'échéance
dart run bin/main.dart list --sort-date
3. Marquer une tâche comme terminée
Bash
dart run bin/main.dart done <TASK_ID>
4. Supprimer une tâche
Bash
dart run bin/main.dart delete <TASK_ID>
🧪 Exécution des Tests Unitaires
Pour lancer l'ensemble des tests unitaires du projet :

Bash
dart test


📁 Structure du Projet
Plaintext
task_cli/
├── bin/
│   └── main.dart                   # Point d'entrée CLI
├── lib/
│   ├── cli/
│   │   └── cli_app.dart            # Gestion des commandes CLI
│   ├── exceptions/
│   │   └── task_exceptions.dart    # Exceptions personnalisées
│   ├── models/
│   │   ├── identifiable.dart       # Interface Identifiable
│   │   ├── json_serializable.dart  # Interface JsonSerializable
│   │   ├── task.dart               # Classe abstraite parent
│   │   ├── basic_task.dart         # Implémentation tâche standard
│   │   └── urgent_task.dart        # Implémentation tâche urgente
│   ├── repositories/
│   │   ├── repository.dart         # Interface générique Repository<T>
│   │   └── json_task_repository.dart # Persistance JSON
│   └── services/
│       └── task_service.dart       # Logique métier
├── test/
│   ├── fake_repository.dart        # Repository de test en mémoire
│   ├── task_test.dart              # Tests des modèles
│   └── task_service_test.dart      # Tests de la logique service
├── pubspec.yaml                    # Dépendances du projet
└── tasks.json                      # Fichier d

