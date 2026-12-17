# Déployer la marketplace

Remplace `<marketplace>` par le `name` de `marketplace.json` et `<org>/<depot>` par le dépôt GitHub.

## Accès à un dépôt privé

Claude Code utilise les identifiants Git de la machine. Il n'existe pas de token spécifique à Claude.
- GitHub : `gh auth login`, puis `gh auth setup-git`. La variable `GITHUB_TOKEN` seule ne suffit pas.
- SSH : la clé doit être chargée dans ssh-agent et l'hôte présent dans `known_hosts`.
- Pour forcer HTTPS : `CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1`.

## Installation individuelle

```bash
claude plugin marketplace add <org>/<depot>
claude plugin install <plugin>@<marketplace>
```

## Par projet

Dans le `.claude/settings.json` du projet (modèle : `examples/settings.json`), à commiter :
```json
{
  "extraKnownMarketplaces": {
    "<marketplace>": { "source": { "source": "github", "repo": "<org>/<depot>" }, "autoUpdate": true }
  },
  "enabledPlugins": { "<plugin>@<marketplace>": true }
}
```
- Pris en compte une fois que l'utilisateur a accepté de faire confiance au dossier.
- `enabledPlugins` n'installe pas : chaque membre lance `claude plugin install <plugin>@<marketplace> --scope project`.

## Sur tout le parc (managed settings)

Mêmes clés `extraKnownMarketplaces` et `enabledPlugins`, placées dans les managed settings : console d'administration Claude (Organization settings → Claude Code → Managed settings, rôle Owner), MDM, ou fichier `managed-settings.json`.
- `"<plugin>@<marketplace>": true` active le plugin pour tout le monde ; `false` le bloque et le masque.
- Restreindre les sources autorisées :
  ```json
  { "strictKnownMarketplaces": [ { "source": "github", "repo": "<org>/*" } ] }
  ```
  Cette liste autorise sans rien ajouter : garde `extraKnownMarketplaces` pour déclarer la marketplace. `[]` bloque toutes les sources, y compris la marketplace officielle.
- `blockedMarketplaces` interdit des sources précises ; `disableSideloadFlags: true` interdit le chargement de plugins hors marketplace.

## Catalogue claude.ai / Claude Desktop (Cowork)

Pour les membres qui n'utilisent pas la ligne de commande (plans Team ou Enterprise, rôle Owner) :
1. Organization settings → Plugins → Add → Sync from GitHub (ou GitLab).
2. Le dépôt doit être **privé ou interne**. Sur GitHub, installer la Claude GitHub App sur le dépôt ; cocher « Sync automatically » pour synchroniser à chaque push sur la branche par défaut.
3. Choisir pour chaque plugin : Available to install, Installed by default ou Required.
4. Les utilisateurs de Claude Code reçoivent aussi ces plugins, sous le nom `<plugin>@synced`.

Documentation : https://code.claude.com/docs/en/plugins/create-marketplace
