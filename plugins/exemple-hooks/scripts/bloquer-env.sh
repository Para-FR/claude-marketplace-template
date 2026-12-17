#!/usr/bin/env bash
# Bloque toute écriture dans un fichier .env (code de sortie 2 = refus, message renvoyé à Claude).
input=$(cat)
path=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)
case "$(basename "$path")" in
  .env|.env.*)
    echo "Écriture dans $path bloquée par le plugin exemple-hooks : les fichiers .env ne doivent pas être modifiés par Claude." >&2
    exit 2 ;;
esac
exit 0
