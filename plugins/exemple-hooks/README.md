# exemple-hooks

Plugin d'exemple qui montre comment livrer un hook avec son script.

Le hook `PreToolUse` intercepte les outils `Write` et `Edit` et lance `scripts/bloquer-env.sh`. Si le fichier visé s'appelle `.env` ou `.env.*`, le script refuse l'écriture (code de sortie 2) et explique pourquoi à Claude. Tous les autres fichiers passent normalement.

Installation : `claude plugin install exemple-hooks@marketplace-template`. Le script utilise uniquement bash et sed, sans dépendance à installer.
