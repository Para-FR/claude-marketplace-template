# marketplace-admin

Plugin qui apprend à Claude Code à administrer cette marketplace de plugins.

Il fournit le skill `gerer-marketplace`. Ouvrez Claude Code dans votre clone de la marketplace et demandez par exemple :

- « Personnalise la marketplace pour l'entreprise Acme »
- « Crée un plugin qui contient un skill de rédaction de comptes rendus »
- « Ajoute un serveur MCP au plugin outils-data »
- « Publie une nouvelle version du plugin revue-code »
- « Comment déployer la marketplace sur les postes de l'équipe ? »

Claude suit alors la procédure du skill : structure des fichiers, mise à jour de `marketplace.json`, incrément de version, validation avec `claude plugin validate --strict`.

Installation : `claude plugin install marketplace-admin@marketplace-template` (remplacez `marketplace-template` par le nom de votre marketplace une fois personnalisée). Le skill est aussi chargé automatiquement quand Claude Code est ouvert à la racine de ce dépôt.
