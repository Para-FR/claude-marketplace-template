# claude-marketplace-template

Squelette de **marketplace de plugins Claude Code**, prêt à forker pour créer la marketplace interne de votre équipe.

## Administrer la marketplace avec Claude Code

Le plugin **`marketplace-admin`** fournit le skill `gerer-marketplace`. Ouvrez Claude Code à la racine de ce dépôt : le skill est chargé automatiquement (via `.claude/skills/`). Demandez simplement :

- « Personnalise la marketplace pour l'entreprise Acme, dépôt acme/claude-plugins »
- « Crée un plugin comptes-rendus avec un skill qui rédige un compte rendu à partir de notes »
- « Ajoute un serveur MCP au plugin outils-data »
- « Publie une nouvelle version du plugin comptes-rendus »
- « Comment déployer la marketplace sur les postes de l'équipe ? »

Claude crée les fichiers, met à jour `marketplace.json`, incrémente les versions et lance la validation.

## Contenu

```
.claude-plugin/marketplace.json     Catalogue des plugins
.claude/skills/gerer-marketplace    Lien vers le skill d'administration (chargé dans ce dépôt)
plugins/
  marketplace-admin/                Skill gerer-marketplace : personnaliser, créer, publier, déployer
  exemple-skills/                   Un skill (revue-pr) + un agent (relecteur)
  exemple-hooks/                    Un hook PreToolUse qui bloque l'écriture des .env
examples/settings.json              À copier dans .claude/settings.json de vos projets
.github/workflows/validate.yml      CI : claude plugin validate --strict
```

## Essayer

```bash
claude plugin marketplace add Para-FR/claude-marketplace-template
claude plugin install exemple-skills@marketplace-template
```

En local, après un clone :

```bash
claude plugin marketplace add ./claude-marketplace-template
```

Après une modification d'un plugin, lancez `/reload-plugins` dans la session.

## L'adapter à votre équipe

1. Forkez (ou « Use this template ») vers un dépôt **privé** de votre organisation.
2. Renommez la marketplace (`name` dans `.claude-plugin/marketplace.json`) et remplacez `owner`.
3. Ajoutez vos plugins dans `plugins/<nom>/` et déclarez-les dans `marketplace.json`.
4. **Incrémentez `version`** dans le `plugin.json` à chaque release, sinon les utilisateurs gardent leur copie en cache.
5. Validez : `claude plugin validate . --strict` (la CI le fait à chaque push).

### Structure d'un plugin

```
plugins/mon-plugin/
  .claude-plugin/plugin.json   seul "name" est obligatoire
  skills/<nom>/SKILL.md
  agents/*.md
  hooks/hooks.json
  .mcp.json
  scripts/                     évitez bin/ (refusé par la synchro claude.ai)
```

Dans les hooks et la config MCP, référencez vos fichiers avec `"${CLAUDE_PLUGIN_ROOT}/…"` (entre guillemets).

## Déployer

- **Par projet** : copiez `examples/settings.json` dans `.claude/settings.json` et commitez-le. Chaque membre installe ensuite avec `claude plugin install <plugin>@<marketplace> --scope project`.
- **Sur tout le parc** : mettez `extraKnownMarketplaces` et `enabledPlugins` dans les *managed settings* ; restreignez les sources avec `strictKnownMarketplaces`.
- **claude.ai / Cowork** : Organization settings → Plugins → *Sync from GitHub* (dépôt privé ou interne requis).
- **Dépôt privé** : l'accès passe par les identifiants Git de la machine (`gh auth login` puis `gh auth setup-git`).

Documentation : https://code.claude.com/docs/en/plugins/create-marketplace

## Licence

MIT
