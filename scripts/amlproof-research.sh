#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/viktoor/.openclaw"
OUT_DIR="$ROOT/workspace/state/amlproof"
RAW_ROOT="$OUT_DIR/raw"
STAMP="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
RUN_DIR="$RAW_ROOT/$STAMP"

mkdir -p "$RUN_DIR" "$OUT_DIR"

fetch_page() {
  local name="$1"
  local url="$2"
  curl -fsSL -D "$RUN_DIR/$name.headers" "$url" -o "$RUN_DIR/$name.html"
}

fetch_page "home" "https://amlproof.ai/en"
fetch_page "howitworks" "https://amlproof.ai/en/howitworks"
fetch_page "data_processing" "https://amlproof.ai/en/data_processing"
fetch_page "security_overview" "https://amlproof.ai/security_overview"
fetch_page "risk_methodology" "https://amlproof.ai/risk_methodology"
fetch_page "about_us" "https://amlproof.ai/about_us"
fetch_page "obligatorytest" "https://amlproof.ai/obligatorytest"
fetch_page "status" "https://amlproof.ai/status"
curl -fsSL "https://amlproof.ai/robots.txt" -o "$RUN_DIR/robots.txt"

title_of() {
  local file="$1"
  grep -oPm1 '(?<=<title>).*?(?=</title>)' "$file" || true
}

description_of() {
  local file="$1"
  grep -oPm1 '(?<=<meta name="description" content=").*?(?="/>)' "$file" || true
}

html_lang_of() {
  local file="$1"
  grep -oPm1 '(?<=<html lang=").*?(?=")' "$file" || true
}

bool_rg() {
  local pattern="$1"
  local file="$2"
  if rg -qi "$pattern" "$file"; then
    printf 'true'
  else
    printf 'false'
  fi
}

home_title="$(title_of "$RUN_DIR/home.html")"
home_description="$(description_of "$RUN_DIR/home.html")"
howitworks_title="$(title_of "$RUN_DIR/howitworks.html")"
howitworks_description="$(description_of "$RUN_DIR/howitworks.html")"
data_processing_title="$(title_of "$RUN_DIR/data_processing.html")"
data_processing_lang="$(html_lang_of "$RUN_DIR/data_processing.html")"

stack_next="false"
if rg -qi 'x-powered-by: Next\.js|/_next/|turbopack' "$RUN_DIR/home.headers" "$RUN_DIR/home.html"; then
  stack_next="true"
fi
stack_vercel="$(bool_rg '^server: Vercel' "$RUN_DIR/home.headers")"
stack_sentry="$(bool_rg 'sentry-trace|sentry-release' "$RUN_DIR/home.html")"
stack_gtag="$(bool_rg 'googletagmanager|gtag/js' "$RUN_DIR/home.html")"
stack_synthesia="false"
if rg -qi 'share\.synthesia\.io' "$RUN_DIR/home.html" "$RUN_DIR/howitworks.html" "$RUN_DIR/data_processing.html"; then
  stack_synthesia="true"
fi

has_multitenant="$(bool_rg 'multi-tenant|multiple companies|multiple organizations|manage the AML agenda for multiple companies' "$RUN_DIR/home.html")"
has_roles="$(bool_rg 'full access to all organization features|manage users and AML cases|read-only access' "$RUN_DIR/home.html")"
has_credits="$(bool_rg 'credits|monthly credit top-ups|3 free credits|Pricing / Credits|Pricing &amp; Credits' "$RUN_DIR/home.html")"
has_two_documents="$(bool_rg 'two different identity documents|upload two identity documents' "$RUN_DIR/home.html")"
has_microtransfer="$(bool_rg 'micro-transfer|micro transfer' "$RUN_DIR/home.html")"
uses_opensanctions="$(bool_rg 'OpenSanctions' "$RUN_DIR/data_processing.html")"
uses_gemini="$(bool_rg 'Google \\(Gemini AI\\)|Gemini AI' "$RUN_DIR/data_processing.html")"
local_sanctions_search="$(bool_rg 'data is imported and searched locally; no client data is sent' "$RUN_DIR/data_processing.html")"
data_processing_lang_bug="false"
if [[ "$data_processing_lang" == "cs" ]]; then
  data_processing_lang_bug="true"
fi

jq -n \
  --arg generated_at "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  --arg run_dir "$RUN_DIR" \
  --arg home_title "$home_title" \
  --arg home_description "$home_description" \
  --arg howitworks_title "$howitworks_title" \
  --arg howitworks_description "$howitworks_description" \
  --arg data_processing_title "$data_processing_title" \
  --arg data_processing_lang "$data_processing_lang" \
  --argjson stack_next "$stack_next" \
  --argjson stack_vercel "$stack_vercel" \
  --argjson stack_sentry "$stack_sentry" \
  --argjson stack_gtag "$stack_gtag" \
  --argjson stack_synthesia "$stack_synthesia" \
  --argjson has_multitenant "$has_multitenant" \
  --argjson has_roles "$has_roles" \
  --argjson has_credits "$has_credits" \
  --argjson has_two_documents "$has_two_documents" \
  --argjson has_microtransfer "$has_microtransfer" \
  --argjson uses_opensanctions "$uses_opensanctions" \
  --argjson uses_gemini "$uses_gemini" \
  --argjson local_sanctions_search "$local_sanctions_search" \
  --argjson data_processing_lang_bug "$data_processing_lang_bug" \
  '
  {
    generated_at: $generated_at,
    run_dir: $run_dir,
    pages: {
      home: {
        title: $home_title,
        description: $home_description
      },
      howitworks: {
        title: $howitworks_title,
        description: $howitworks_description,
        four_step_process: ["Assessment", "OE Profile", "Verification", "Monitoring"]
      },
      data_processing: {
        title: $data_processing_title,
        html_lang: $data_processing_lang
      }
    },
    stack: {
      nextjs: $stack_next,
      vercel: $stack_vercel,
      sentry: $stack_sentry,
      google_analytics: $stack_gtag,
      synthesia_embed: $stack_synthesia
    },
    product_signals: {
      multitenant: $has_multitenant,
      roles: $has_roles,
      credits_and_subscription: $has_credits,
      two_identity_documents: $has_two_documents,
      microtransfer_verification: $has_microtransfer
    },
    vendor_signals: {
      opensanctions: $uses_opensanctions,
      google_gemini: $uses_gemini,
      local_sanctions_search_claim: $local_sanctions_search
    },
    issues: {
      data_processing_en_page_has_cs_lang: $data_processing_lang_bug
    }
  }
  ' > "$OUT_DIR/latest-summary.json"

generated_at_md="$(jq -r '.generated_at' "$OUT_DIR/latest-summary.json")"
run_dir_md="$(jq -r '.run_dir' "$OUT_DIR/latest-summary.json")"
home_title_md="$(jq -r '.pages.home.title' "$OUT_DIR/latest-summary.json")"
home_description_md="$(jq -r '.pages.home.description' "$OUT_DIR/latest-summary.json")"
howitworks_description_md="$(jq -r '.pages.howitworks.description' "$OUT_DIR/latest-summary.json")"
data_processing_lang_md="$(jq -r '.pages.data_processing.html_lang' "$OUT_DIR/latest-summary.json")"
stack_next_md="$(jq -r '.stack.nextjs' "$OUT_DIR/latest-summary.json")"
stack_vercel_md="$(jq -r '.stack.vercel' "$OUT_DIR/latest-summary.json")"
stack_sentry_md="$(jq -r '.stack.sentry' "$OUT_DIR/latest-summary.json")"
stack_gtag_md="$(jq -r '.stack.google_analytics' "$OUT_DIR/latest-summary.json")"
stack_synthesia_md="$(jq -r '.stack.synthesia_embed' "$OUT_DIR/latest-summary.json")"
multitenant_md="$(jq -r '.product_signals.multitenant' "$OUT_DIR/latest-summary.json")"
roles_md="$(jq -r '.product_signals.roles' "$OUT_DIR/latest-summary.json")"
credits_md="$(jq -r '.product_signals.credits_and_subscription' "$OUT_DIR/latest-summary.json")"
two_docs_md="$(jq -r '.product_signals.two_identity_documents' "$OUT_DIR/latest-summary.json")"
microtransfer_md="$(jq -r '.product_signals.microtransfer_verification' "$OUT_DIR/latest-summary.json")"
opensanctions_md="$(jq -r '.vendor_signals.opensanctions' "$OUT_DIR/latest-summary.json")"
gemini_md="$(jq -r '.vendor_signals.google_gemini' "$OUT_DIR/latest-summary.json")"
local_search_md="$(jq -r '.vendor_signals.local_sanctions_search_claim' "$OUT_DIR/latest-summary.json")"
lang_bug_md="$(jq -r '.issues.data_processing_en_page_has_cs_lang' "$OUT_DIR/latest-summary.json")"

cat > "$OUT_DIR/latest-summary.md" <<EOF
# AMLProof Snapshot

- Generated at: $generated_at_md
- Raw capture: $run_dir_md
- Home title: $home_title_md
- Home description: $home_description_md
- How it works: $howitworks_description_md
- Data processing page html lang: $data_processing_lang_md

## Stack Signals

- Next.js: $stack_next_md
- Vercel: $stack_vercel_md
- Sentry: $stack_sentry_md
- Google Analytics: $stack_gtag_md
- Synthesia embed: $stack_synthesia_md

## Product Signals

- Multi-tenant organizations: $multitenant_md
- Role model exposed: $roles_md
- Credits / subscription model: $credits_md
- Two-identity-document flow: $two_docs_md
- Micro-transfer verification signal: $microtransfer_md

## Vendor Signals

- OpenSanctions: $opensanctions_md
- Google Gemini AI: $gemini_md
- Local sanctions search claim: $local_search_md

## Known Issues

- \`/en/data_processing\` returns \`lang="cs"\`: $lang_bug_md
EOF

jq -c '.' "$OUT_DIR/latest-summary.json" >> "$OUT_DIR/history.jsonl"
