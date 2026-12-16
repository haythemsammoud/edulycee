# Architecture du projet EduLycee

## Présentation

EduLycee est une application mobile de gestion scolaire développée avec Flutter.

Le projet utilise la Clean Architecture afin de séparer les responsabilités et faciliter la maintenance et l'évolution de l'application.

## 1. Core

Dossier : `lib/core/`

Contient les éléments communs :
- Constants : constantes générales.
- Errors : gestion des exceptions.
- Network : contrats liés au réseau.
- Utils : fonctions utilitaires et validateurs.

## 2. Data

Dossier : `lib/data/`

Gère l'accès aux données :
- Datasources : sources de données locales et distantes.
- Models : représentation des données.
- Repositories : implémentations des contrats du Domain.

## 3. Domain

Dossier : `lib/domain/`

Contient la logique métier :
- Entities : objets métier.
- Repositories : contrats d'accès aux données.
- Usecases : cas d'utilisation.

Cette couche reste indépendante de Flutter et Firebase.

## 4. Presentation

Dossier : `lib/presentation/`

Gère l'interface utilisateur :
- Pages : écrans de l'application.
- BLoC : gestion des états.
- Widgets : composants réutilisables.
- Themes : styles visuels.

## 5. Injection

Dossier : `lib/injection/`

Centralise l'initialisation et l'injection des dépendances.

## Règles de dépendance

- Presentation dépend de Domain.
- Data implémente les contrats définis dans Domain.
- Domain ne dépend ni de Data ni de Presentation.
- Core fournit les éléments communs.
- Injection assemble les dépendances nécessaires.

## Évolution

Les fonctionnalités seront développées progressivement selon le planning des 20 jours du projet.
