# Projet Ruby — Gestion d'événements (POO)

## Description

Ce petit projet en Ruby illustre la programmation orientée objet (POO) via une application simple de gestion d'événements. Il contient des classes pour représenter des utilisateurs et des événements, ainsi que des tests RSpec couvrant le comportement attendu.

## Objectifs pédagogiques

- Apprendre la conception d'objets en Ruby (classes, instances, responsabilités).
- Ecrire des tests unitaires avec RSpec.
- Organiser un projet Ruby simple avec une structure claire.

## Prérequis

- Ruby (version 2.5+ recommandée) installée sur votre machine.
- Bundler pour gérer les dépendances (gem `bundler`).

## Installation

1. Clonez le dépôt ou copiez le dossier dans votre machine.
2. Depuis la racine du projet, installez les dépendances :

```powershell
bundle install
```

## Usage

Le projet contient un point d'entrée minimal `app.rb`. Vous pouvez lancer ce fichier pour exécuter une démonstration basique (si le script est rempli) :

```powershell
ruby app.rb
```

## Structure du projet

- `app.rb` — point d'entrée (script d'exemple/démo).
- `Gemfile` — dépendances du projet.
- `lib/` — code source principal :
  - `event.rb` — classe représentant un événement.
  - `user.rb` — classe représentant un utilisateur.
- `spec/` — tests RSpec :
  - `spec_helper.rb` — configuration des tests.

## Tests

Les tests sont écrits avec RSpec. Pour exécuter la suite de tests :

```powershell
bundle exec rspec
```

## Conventions et bonnes pratiques

- Suivez les principes SOLID lors de l'ajout de nouvelles fonctionnalités.
- Ajoutez des tests pour toute nouvelle logique métier.

## Contribuer

Les contributions sont bienvenues : créez une branche, faites vos modifications et ouvrez une pull request. Pour des corrections rapides, ouvrez d'abord une issue décrivant le changement proposé.
