# 🚗 KARI — Base de données de location de voitures

> **Brief 12 · Sprint 4**  
> **Formation :** YouCode Nador  
> **Apprenant :** Oussama Jrhaider  
> **SGBD :** MySQL  
> **Date de rendu :** 17 décembre 2026

---

## 1. Présentation

KARI est une base de données relationnelle conçue pour une petite agence de location de voitures située à Nador, au Maroc.

Le projet vise à structurer la gestion des clients, des véhicules, des réservations, des paiements et des entretiens afin de remplacer une gestion manuelle et de garantir la cohérence des informations.

Ce dépôt contient le schéma SQL, les données de test, les requêtes métier et le diagramme entité-association (ERD).

## 2. Installation

### SGBD choisi

- **Système de gestion :** MySQL
- **Base de données :** `kari`
- **Langage :** SQL

### Prérequis

- MySQL Server installé et démarré.
- MySQL Command Line Client ou MySQL Workbench.
- Git (facultatif).

### Cloner le projet

```bash
git clone https://github.com/HolyAtomic/Kari-sql.git
cd Kari
```

### Exécuter les scripts

Depuis le client MySQL :

**1. Créer la base de données et les tables**

```sql
SOURCE database/schema.sql;
```

**2. Insérer les données de test**

```sql
SOURCE database/seed.sql;
```

**3. Exécuter les requêtes métier**

```sql
SOURCE database/queries.sql;
```

Les scripts doivent être exécutés dans cet ordre afin de respecter les dépendances entre les tables.

## 3. Modélisation

### Entités et attributs

La base de données est organisée autour de cinq entités principales.

| Entité | Attributs principaux | Clé primaire |
|---|---|---|
| clients | nom, prenom, telephone, email, ville, date_obtention_permis | id_client |
| voitures | immatriculation, marque, modele, annee, carburant, couleur, kilometrage, prix_par_jour | id_voiture |
| reservations | id_client, id_voiture, date_debut, date_fin, statut | id_reservation |
| paiements | id_reservation, date_paiement, montant, mode | id_paiement |
| entretiens | id_voiture, type, date_prevue, date_realisee, cout | id_entretien |

### Relations et cardinalités

| Relation | Cardinalité | Clé étrangère |
|---|---|---|
| Client → Réservation | 1:N | reservations.id_client |
| Voiture → Réservation | 1:N | reservations.id_voiture |
| Réservation → Paiement | 1:N | paiements.id_reservation |
| Voiture → Entretien | 1:N | entretiens.id_voiture |

**Explication :**

- Un client peut effectuer plusieurs réservations.
- Une voiture peut apparaître dans plusieurs réservations à différentes périodes.
- Une réservation peut être associée à plusieurs paiements.
- Une voiture peut avoir plusieurs entretiens au cours de sa durée de vie.

### ERD — Entity Relationship Diagram

Le diagramme représente les cinq entités, leurs attributs, leurs clés primaires et étrangères ainsi que les relations entre elles.

![Diagramme ERD de KARI](docs/erd.png)

## 4. Choix de modélisation (au moins 3, justifiés)

**1. Séparation des entités**

- **Choix :** Séparer les clients, les voitures, les réservations, les paiements et les entretiens dans des tables indépendantes.
- **Pourquoi :** Éviter la duplication des informations et faciliter la maintenance de la base de données.

**2. Utilisation d'une table réservations**

- **Choix :** Utiliser la table `reservations` pour relier les clients aux voitures.
- **Pourquoi :** Un client peut louer plusieurs voitures au fil du temps et une voiture peut être louée par différents clients à différentes périodes. La réservation permet de conserver l'historique de ces opérations.

**3. Séparation des paiements**

- **Choix :** Créer une table `paiements` liée à `reservations`.
- **Pourquoi :** Permettre d'enregistrer plusieurs paiements pour une même réservation et de conserver un historique financier.

**4. Séparation des entretiens**

- **Choix :** Créer une table `entretiens` liée à `voitures`.
- **Pourquoi :** Suivre l'historique de maintenance de chaque véhicule sans répéter ses informations dans plusieurs tables.

## 5. Contraintes d'intégrité

Les contraintes permettent de garantir la validité des données et de maintenir les relations entre les différentes tables.

| Table | Contrainte | Type | Règle de gestion |
|---|---|---|---|
| clients | id_client | PK | Identifiant unique du client. |
| clients | nom, prenom | NOT NULL | Le nom et le prénom sont obligatoires. |
| clients | telephone | UNIQUE | Un numéro de téléphone ne doit pas être dupliqué. |
| voitures | id_voiture | PK | Identifiant unique du véhicule. |
| voitures | immatriculation | UNIQUE | Chaque véhicule doit avoir une immatriculation unique. |
| voitures | marque, modele | NOT NULL | Les informations principales du véhicule sont obligatoires. |
| reservations | id_reservation | PK | Identifiant unique de la réservation. |
| reservations | id_client | FK | Chaque réservation doit référencer un client existant. |
| reservations | id_voiture | FK | Chaque réservation doit référencer un véhicule existant. |
| reservations | statut | DEFAULT | Le statut initial est `en_attente`. |
| paiements | id_paiement | PK | Identifiant unique du paiement. |
| paiements | id_reservation | FK | Chaque paiement doit référencer une réservation existante. |
| entretiens | id_entretien | PK | Identifiant unique de l'entretien. |
| entretiens | id_voiture | FK | Chaque entretien doit référencer un véhicule existant. |
| entretiens | date_realisee | DEFAULT NULL | La date de réalisation peut rester inconnue tant que l'entretien n'est pas effectué. |

### Suppression d'un véhicule référencé

La suppression d'un véhicule qui possède des réservations ou des entretiens référencés est refusée par la contrainte de clé étrangère.

**Justification :** Conserver l'historique des réservations et des entretiens et éviter la suppression accidentelle de données liées.

Les clés étrangères sont définies sans suppression en cascade explicite dans le schéma actuel.

## 6. Nettoyage des données brutes

Les données sources nécessitent une vérification avant leur intégration dans la base de données.

| Fichier | Anomalie repérée | Décision | Justification |
|---|---|---|---|
| Clients | Doublon C03 / C03b | Conserver un seul enregistrement après vérification | Éviter les doublons de clients. |
| Réservations | Doublon R023 / R014 | Conserver un seul enregistrement après vérification | Éviter les réservations dupliquées. |
| Réservations | R024 chevauche R016 pour le véhicule 60342-A-6 | Vérification nécessaire | Éviter les conflits de réservation. |
| Réservations | Dates invalides dans R025 | Isoler l'enregistrement | Ne pas intégrer des dates incohérentes. |
| Paiements | P018 contient « 400 DH » | Convertir en 40000 centimes si le stockage utilise les centimes | Uniformiser le format monétaire. |
| Entretiens | E10 contient « assurance » | Vérifier la classification | Distinguer une opération d'entretien d'une dépense d'assurance. |

**Important :** Le fichier `seed.sql` actuel contient un jeu de données de test synthétique. Il ne représente pas encore une importation nettoyée et validée de l'intégralité des fichiers Excel d'origine.

Les décisions ci-dessus décrivent les anomalies identifiées dans les données sources et doivent être appliquées et vérifiées avant de déclarer le nettoyage terminé.

## 7. Jeu d'essai

Le jeu de données actuellement utilisé dans `seed.sql` est synthétique.

| Table | Nombre de lignes |
|---|---:|
| clients | 8 |
| voitures | 6 |
| reservations | 20 |
| paiements | 12 |
| entretiens | 8 |
| **Total** | **54** |

Ces données permettent de tester les relations entre les tables et d'exécuter les requêtes SQL.

### Tests d'erreur à documenter

**1. Insertion d'une immatriculation en double**

- Action : insérer un véhicule avec une immatriculation déjà utilisée.
- Résultat attendu : MySQL refuse l'insertion à cause de la contrainte `UNIQUE`.
- Capture : `docs/captures/duplicate-immatriculation.png`

**2. Suppression d'une ligne référencée**

- Action : tenter de supprimer un véhicule associé à une réservation ou à un entretien.
- Résultat attendu : MySQL refuse la suppression à cause de la clé étrangère.
- Capture : `docs/captures/referenced-vehicle-delete.png`

*Les résultats réels et les captures doivent être ajoutés après exécution des tests.*

## 8. Requêtes métier

Le fichier `database/queries.sql` regroupe les requêtes permettant de répondre aux besoins de gestion de l'agence.

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Quels véhicules sont disponibles aujourd'hui ? | SELECT, JOIN, WHERE, NOT EXISTS |
| 2 | Quelles sont les réservations d'un client avec le modèle et l'immatriculation ? | JOIN, WHERE |
| 3 | Quel est le chiffre d'affaires par mois ? | SUM, GROUP BY |
| 4 | Quels clients n'ont effectué aucune réservation ? | LEFT JOIN, IS NULL |
| 5 | Quels véhicules ont un prix supérieur au prix moyen ? | AVG, sous-requête |
| 6 | Combien de réservations existe-t-il par statut ? | GROUP BY, COUNT |
| 7 | Quels clients ont effectué plus de deux réservations ? | GROUP BY, HAVING |
| 8 | Quel est le total des paiements encaissés par véhicule ? | JOIN, SUM, GROUP BY |
| 9 | Quels entretiens sont prévus dans les 30 prochains jours ? | WHERE, DATE functions |
| 10 | Quels sont les trois véhicules les plus loués ? | JOIN, COUNT, ORDER BY, LIMIT |

Ces requêtes permettent d'exploiter les données et de produire des informations utiles pour le suivi quotidien de l'agence.

## 9. Difficultés rencontrées

Plusieurs difficultés techniques ont été rencontrées pendant la réalisation du projet.

| Difficulté | Solution |
|---|---|
| Comprendre les relations entre les différentes entités | Analyser les besoins métier et construire un ERD avant l'implémentation. |
| Définir correctement les clés étrangères | Vérifier les références entre les tables et respecter l'ordre de création. |
| Corriger les erreurs de syntaxe SQL | Vérifier les types de données, les virgules, les parenthèses et les points-virgules. |
| Gérer les données incohérentes | Identifier les doublons et les valeurs invalides dans les données sources. |
| Vérifier les contraintes d'intégrité | Utiliser des insertions et suppressions de test pour vérifier le comportement de MySQL. |
| Construire les requêtes avec plusieurs tables | Utiliser progressivement les jointures, les fonctions d'agrégation et les sous-requêtes. |

## 10. Captures

Les captures d'écran permettent de démontrer le fonctionnement de la base de données et la validation des scripts.

| Capture | Description |
|---|---|
| `docs/captures/erd.png` | Diagramme entité-association. |
| `docs/captures/schema.png` | Tables créées dans MySQL. |
| `docs/captures/seed.png` | Données insérées avec succès. |
| `docs/captures/queries.png` | Résultats des requêtes métier. |
| `docs/captures/duplicate-immatriculation.png` | Erreur lors d'une insertion en double. |
| `docs/captures/referenced-vehicle-delete.png` | Erreur lors de la suppression d'un véhicule référencé. |

---

## 👨‍💻 Auteur

**Oussama Jrhaider**

- GitHub: [@HolyAtomic](https://github.com/HolyAtomic)
- LinkedIn: [Oussama Jrhaider](https://www.linkedin.com/in/oussama-jrhaider-a0b106281)

**Formation :** YouCode Nador

---

*Projet pédagogique réalisé dans le cadre du parcours de développement web à YouCode.*