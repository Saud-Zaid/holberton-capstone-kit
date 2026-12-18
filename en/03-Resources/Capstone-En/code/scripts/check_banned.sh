#!/usr/bin/env bash
set -euo pipefail
banned_pkgs='"(@supabase/supabase-js|appwrite|pocketbase|parse|@clerk/[a-z-]+|auth0|@auth0/[a-z-]+|hasura|strapi|@directus/[a-z-]+|airtable)"'
banned_imports="firebase/(auth|firestore|database|functions)|firebase-admin/(auth|firestore)"
fail=0
if grep -rEn --include=package.json "$banned_pkgs" . --exclude-dir=node_modules; then
  echo "Banned package found"; fail=1
fi
if grep -rEn --include=requirements*.txt -i "^(supabase|appwrite|pocketbase|auth0|firebase-admin)" .; then
  echo "Banned Python package found"; fail=1
fi
if grep -rEn --exclude-dir=node_modules --include=*.{js,jsx,ts,tsx} "$banned_imports" .; then
  echo "Banned Firebase import found (only messaging, analytics, hosting are allowed)"; fail=1
fi
exit $fail
