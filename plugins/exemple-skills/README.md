# exemple-skills

Plugin d'exemple qui montre comment empaqueter des skills et des agents.

- **Skill `revue-pr`** : relit le diff courant selon une checklist d'équipe (nommage, secrets en dur, gestion des erreurs, tests) et rend un tableau des problèmes triés par gravité. Remplacez la checklist par la vôtre dans `skills/revue-pr/SKILL.md`.
- **Agent `relecteur`** : relit une documentation en français, en lecture seule, et propose des corrections.

Installation : `claude plugin install exemple-skills@marketplace-template`. Aucune configuration supplémentaire n'est nécessaire.
