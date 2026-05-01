# Dogstr - La plateforme des Dogsitters (S5J4)

## 📝 Présentation
Dogstr est une application back-end permettant de gérer des promenades de chiens (`Strolls`). Elle illustre parfaitement l'utilisation de tables de jointure pour lier des `Dogsitters` et des `Dogs` au sein de différentes `Cities`.

## 🚀 Guide de démarrage
Comportement attendu pour faire tourner l'app :

1. **Installation :** `bundle install`
2. **Migration :** `rails db:migrate` (Crée les tables `dogs`, `dogsitters`, `strolls` et `cities`).
3. **Données de test :** `rails db:seed` (Peuple la base avec des noms de chiens et de promeneurs aléatoires).

## 🔍 Vérification
Lancez `rails c` et testez la relation :
```ruby
Dogsitter.first.dogs # Affiche la liste des chiens promenés par le premier sitter
