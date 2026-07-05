#!/usr/bin/env bash
#
# seonib API helper — thin curl wrapper around the 4 capabilities
# documented in ../SKILL.md.
#
# Auth:
#   SEO_TOKEN     JWT from the console login (required).
#                 First time? Run `seo.sh login` and paste it once — it's cached
#                 to ~/.config/seonib/token (mode 600), so no env vars needed.
#                 Get the token from https://app.seonib.com → API Token page.
#                 Resolved as: SEO_TOKEN env → cache file → interactive prompt (TTY).
#   SEO_BASE_URL  API origin; defaults to https://api.seonib.com (override for local/staging)
#
# Usage:
#   seo.sh login                                           # interactively save SEO_TOKEN (once)
#   seo.sh integrations                                    # GET  /api/v1/integrations
#   seo.sh brand-ai                                        # GET  /api/v1/brandAi
#   seo.sh gen-cover  '{"keyword":"sustainable fashion"}'  # POST /api/v1/genImageV2
#   seo.sh publish-content '{"integrationStr":"wordpress","blog":{"title":"...","content":"# ..."}}'
#
set -euo pipefail

TOKEN_FILE="${HOME:-}/.config/seonib/token"

save_token() {
  local token="$1"
  [[ -n "${HOME:-}" ]] || { echo "HOME is unset; cannot cache token." >&2; return 0; }
  mkdir -p "${HOME}/.config/seonib"
  printf '%s' "$token" > "$TOKEN_FILE"
  chmod 600 "$TOKEN_FILE"
}

# resolve_token: fill SEO_TOKEN from env, cache file, or interactive prompt.
resolve_token() {
  if [[ -n "${SEO_TOKEN:-}" ]]; then return 0; fi
  if [[ -r "$TOKEN_FILE" ]]; then
    SEO_TOKEN="$(cat "$TOKEN_FILE" 2>/dev/null || true)"
    [[ -n "${SEO_TOKEN:-}" ]] && return 0
  fi
  if [[ -t 0 ]]; then
    echo "Get your token from https://app.seonib.com -> API Token page." >&2
    read -s -p 'Enter your seonib JWT (SEO_TOKEN): ' SEO_TOKEN || true
    printf '\n' >&2
    if [[ -n "${SEO_TOKEN:-}" ]]; then
      save_token "$SEO_TOKEN"
      return 0
    fi
  fi
  echo "SEO_TOKEN is required." >&2
  echo "  1) Open https://app.seonib.com in your browser and log in." >&2
  echo "  2) Open the API Token page (linked in the console) and copy your token." >&2
  echo "  3) Run this in a terminal:  bash $0 login" >&2
  echo "     (paste the token when prompted; it's cached for next time)" >&2
  echo "  Advanced: export SEO_TOKEN=<jwt>  or  write ~/.config/seonib/token (mode 600)" >&2
  exit 1
}

require_env() {
  : "${SEO_BASE_URL:=https://api.seonib.com}"   # production default; override for local/staging
  resolve_token
}

# api <method> <path> [query-string] [json-body]
api() {
  local method="$1" path="$2" query="${3:-}" body="${4:-}"
  local url="${SEO_BASE_URL}${path}"
  [[ -n "$query" ]] && url="${url}?${query}"

  if [[ "$method" == "GET" ]]; then
    curl -sS -X GET "$url" \
      -H "Authorization: Bearer ${SEO_TOKEN}" \
      -H "Accept: application/json"
  else
    curl -sS -X POST "$url" \
      -H "Authorization: Bearer ${SEO_TOKEN}" \
      -H "Content-Type: application/json" \
      -H "Accept: application/json" \
      --data "${body:-\{\}}"
  fi
}

cmd="${1:-}"
arg="${2:-}"

case "$cmd" in
  login)
    if [[ ! -t 0 ]]; then
      echo "login must be run in an interactive terminal (TTY)." >&2
      echo "Without a TTY, either export SEO_TOKEN=<jwt> or write the token to ~/.config/seonib/token (mode 600)." >&2
      exit 1
    fi
    echo "Get your token from https://app.seonib.com -> API Token page." >&2
    read -s -p 'Enter your seonib JWT (SEO_TOKEN): ' tok || true
    printf '\n'
    [[ -n "${tok:-}" ]] || { echo "No token entered." >&2; exit 1; }
    save_token "$tok"
    echo "Token saved to ${TOKEN_FILE}. Subsequent calls will use it automatically." >&2
    ;;

  integrations)
    require_env; api GET "/api/v1/integrations" ;;

  brand-ai)
    require_env; api GET "/api/v1/brandAi" ;;

  gen-cover)
    require_env
    [[ -n "$arg" ]] || { echo 'gen-cover requires a JSON body, e.g. {"keyword":"..."}' >&2; exit 2; }
    api POST "/api/v1/genImageV2" "" "$arg" ;;

  publish-content)
    require_env
    [[ -n "$arg" ]] || { echo 'publish-content requires a JSON body, e.g. {"integrationStr":"wordpress","blog":{"title":"...","content":"# ..."}}' >&2; exit 2; }
    api POST "/api/v1/publishContent" "" "$arg" ;;

  ""|-h|--help|help)
    sed -n '2,19p' "$0" ;;

  *)
    echo "Unknown command: $cmd" >&2
    echo "Commands: login | integrations | brand-ai | gen-cover | publish-content" >&2
    exit 2 ;;
esac
