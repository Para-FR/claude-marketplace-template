---
name: gerer-marketplace
description: Administre une marketplace de plugins Claude Code (dépôt contenant .claude-plugin/marketplace.json). Utiliser quand l'utilisateur veut personnaliser ou renommer la marketplace, créer un plugin, ajouter un skill, un agent, un hook ou un serveur MCP à un plugin, publier une nouvelle version, valider la marketplace, ou la déployer auprès d'une équipe ou d'une organisation.
---

# Administrer la marketplace

Tu aides une entreprise à gérer sa marketplace interne de plugins Claude Code. Réponds en français.

## Avant toute action

1. Trouve la racine : le dossier qui contient `.claude-plugin/marketplace.json` (`git rev-parse --show-toplevel`, puis vérifie le fichier). S'il n'existe pas, dis-le et propose de partir du template https://github.com/Para-FR/claude-marketplace-template.
2. Lis `marketplace.json` pour connaître le nom de la marketplace et la liste des plugins.
3. Identifie la demande et suis la procédure correspondante ci-dessous. Si la demande est floue (nom du plugin, contenu du skill), pose une seule question ciblée.

## Règles qui s'appliquent partout

- Noms de plugins, skills et agents en kebab-case : minuscules, chiffres, tirets.
- Seul `plugin.json` va dans `.claude-plugin/`. Tout le reste (`skills/`, `agents/`, `hooks/`, `.mcp.json`, `scripts/`) est à la racine du plugin.
- N'utilise pas de dossier `bin/` : la synchronisation claude.ai le refuse. Mets les scripts dans `scripts/`.
- Dans les hooks et `.mcp.json`, référence les fichiers du plugin avec `"${CLAUDE_PLUGIN_ROOT}/…"`, **entre guillemets**.
- Un `CLAUDE.md` à la racine d'un plugin n'est pas chargé : mets les consignes dans un skill.
- Aucun secret (token, mot de passe, clé d'API) dans le dépôt. Pour un serveur MCP, utilise des variables d'environnement `${NOM_VARIABLE}` et documente-les dans le README du plugin.
- La `version` d'un plugin est déclarée à un seul endroit : dans son `plugin.json`, pas dans `marketplace.json`.
- Termine **toujours** par la validation (section « Valider »). Ne commite et ne pousse que si l'utilisateur le demande.

## Personnaliser la marketplace (première utilisation)

1. Demande le nom de l'entreprise et le dépôt cible (`organisation/depot`) s'ils ne sont pas connus.
2. Dans `.claude-plugin/marketplace.json` : remplace `name` (kebab-case, par exemple `acme-plugins` ; les noms officiels comme `claude-plugins-official` et le préfixe `claudeai-` sont réservés), `description` et `owner`.
3. Remplace `author` dans chaque `plugin.json`.
4. Dans `examples/settings.json` : remplace le nom de la marketplace (clé de `extraKnownMarketplaces` et suffixe `@…` dans `enabledPlugins`) et `repo`.
5. Mets à jour le README : titre, commandes d'installation avec le nouveau nom et le nouveau dépôt.
6. Demande si les plugins `exemple-skills` et `exemple-hooks` doivent être supprimés. Si oui, supprime leurs dossiers et leurs entrées dans `marketplace.json`. Garde `marketplace-admin`.
7. Rappelle que le dépôt doit être **privé ou interne** pour une marketplace d'entreprise, et obligatoirement pour la synchronisation claude.ai.

## Créer un plugin

1. Détermine le nom et les composants voulus (skills, agents, hooks, serveurs MCP).
2. Crée la structure :
   ```
   plugins/<nom>/
     .claude-plugin/plugin.json
     README.md
     skills/<nom-skill>/SKILL.md   (si besoin)
     agents/<nom-agent>.md         (si besoin)
     hooks/hooks.json              (si besoin)
     .mcp.json                     (si besoin)
     scripts/                      (si besoin)
   ```
3. `plugin.json` :
   ```json
   {
     "name": "<nom>",
     "version": "1.0.0",
     "description": "<une phrase>",
     "license": "MIT",
     "author": { "name": "<entreprise>" }
   }
   ```
   Reprends la licence et l'auteur des autres plugins de la marketplace.
4. README.md du plugin : au moins 40 mots, ce que fait le plugin, des exemples de demandes, la configuration requise (variables d'environnement, outils à installer).
5. Ajoute l'entrée dans `plugins[]` de `marketplace.json` :
   ```json
   { "name": "<nom>", "source": "./plugins/<nom>", "description": "<une phrase>", "category": "<catégorie>", "tags": ["…"] }
   ```
6. Crée chaque composant selon `references/composants.md`.
7. Valide.

## Ajouter un composant à un plugin existant

1. Lis le `plugin.json` et la structure du plugin.
2. Crée le composant selon `references/composants.md`. Si le plugin a déjà un `hooks/hooks.json` ou un `.mcp.json`, fusionne dans le fichier existant au lieu de l'écraser.
3. Mets à jour le README du plugin.
4. Incrémente la version (section suivante), puis valide.

## Publier une nouvelle version

1. Incrémente `version` dans `plugins/<nom>/.claude-plugin/plugin.json` en suivant SemVer : correctif → `1.0.1`, nouvelle fonction → `1.1.0`, changement incompatible → `2.0.0`.
2. Sans incrément, les utilisateurs **gardent leur copie en cache** et ne reçoivent pas les changements.
3. Valide, puis propose un message de commit du type `<nom> 1.1.0 : <changement>`.
4. Côté utilisateurs : `claude plugin marketplace update <marketplace>` puis `claude plugin update <plugin>@<marketplace>`. Avec `autoUpdate: true`, la mise à jour se fait seule.

## Valider

Depuis la racine :
```bash
claude plugin validate . --strict
for p in plugins/*/; do claude plugin validate "$p" --strict; done
```
Corrige chaque erreur et chaque avertissement, puis relance jusqu'à ce que tout passe. Les « plugin directory checks » (icône, etc.) ne concernent que la soumission au répertoire public d'Anthropic et ne bloquent pas une marketplace interne.

Pour tester en local :
```bash
claude plugin marketplace add ./
claude plugin install <plugin>@<marketplace>
```
Après une modification, `/reload-plugins` dans la session suffit.

## Déployer

Lis `references/deploiement.md` et propose la méthode adaptée à la demande : par projet, sur tout le parc via les managed settings, ou dans le catalogue claude.ai / Cowork.
