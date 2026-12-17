---
name: revue-pr
description: Relit le diff courant selon la checklist de l'équipe. Utiliser quand l'utilisateur demande une revue, une relecture de PR ou « check mon code ».
---

# Revue de PR selon les conventions de l'équipe

1. Récupère le diff : `git diff --staged` puis, s'il est vide, `git diff main...HEAD`.
2. Vérifie chaque point de la checklist :
   - Nommage clair, pas d'abréviations obscures
   - Pas de secret, token ou URL interne en dur
   - Gestion des erreurs explicite
   - Tests ajoutés ou mis à jour
3. Rends un tableau `Fichier | Ligne | Problème | Suggestion`, trié par gravité.

> Remplacez cette checklist par celle de votre équipe.
