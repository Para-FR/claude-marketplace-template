# Modèles de composants

## Skill — `skills/<nom-skill>/SKILL.md`

```markdown
---
name: <nom-skill>
description: <Ce que fait le skill>. Utiliser quand <situations et formulations de l'utilisateur qui doivent le déclencher>.
---

# <Titre>

<Instructions pas à pas pour Claude : étapes, règles, format de sortie attendu.>
```

- La `description` décide quand Claude charge le skill : décris précisément les situations et les mots que l'utilisateur emploiera.
- Écris des instructions concrètes et vérifiables, pas des généralités.
- Les contenus longs vont dans des fichiers à côté (`references/…md`, modèles, scripts), cités depuis le SKILL.md : Claude ne les lit que lorsqu'il en a besoin.
- Le skill est appelé `<plugin>:<nom-skill>` une fois installé.

## Agent — `agents/<nom-agent>.md`

```markdown
---
name: <nom-agent>
description: <Rôle>. Utiliser pour <tâches à lui confier>.
tools: Read, Grep, Glob
---

<Consignes système de l'agent : rôle, méthode, format du compte rendu.>
```

- `tools` limite les outils de l'agent. Omets la ligne pour lui donner tous les outils. Pour un agent qui ne doit rien modifier : `Read, Grep, Glob`.
- On peut ajouter `model: sonnet` (ou `opus`, `haiku`) pour fixer le modèle.

## Hook — `hooks/hooks.json`

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          { "type": "command", "command": "\"${CLAUDE_PLUGIN_ROOT}/scripts/mon-script.sh\"" }
        ]
      }
    ]
  }
}
```

- Événements courants : `PreToolUse` (avant un outil, peut bloquer), `PostToolUse` (après un outil), `UserPromptSubmit`, `SessionStart`, `Stop`.
- `matcher` filtre les outils par nom (expression régulière : `Bash`, `Write|Edit`…).
- Le script reçoit un JSON sur l'entrée standard (par exemple `tool_input.file_path`). Code de sortie `0` : on laisse faire. Code `2` : on bloque, et le message écrit sur la sortie d'erreur est renvoyé à Claude.
- Rends le script exécutable (`chmod +x`) et commite ce droit.
- Modèle complet : le plugin `exemple-hooks` de cette marketplace, s'il est encore présent.

## Serveur MCP — `.mcp.json` à la racine du plugin

Serveur local lancé en commande :
```json
{
  "mcpServers": {
    "<nom-serveur>": {
      "command": "npx",
      "args": ["-y", "<paquet-npm>"],
      "env": { "API_KEY": "${MON_SERVICE_API_KEY}" }
    }
  }
}
```

Serveur distant :
```json
{
  "mcpServers": {
    "<nom-serveur>": {
      "type": "http",
      "url": "https://mcp.exemple.com/mcp"
    }
  }
}
```

- Jamais de clé en clair : `${VARIABLE}` est lu dans l'environnement de l'utilisateur. Liste les variables à définir dans le README du plugin.
- Un script fourni avec le plugin se référence avec `"${CLAUDE_PLUGIN_ROOT}/scripts/…"`.
