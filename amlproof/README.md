# AMLProof Competitive Teardown

This folder is the operating system for a public-source teardown of `https://amlproof.ai/en`
and for designing an original competing product with parity plus improvements.

Primary outcomes:

- understand what AML PROOF is, who it serves, and how it works
- infer the product, workflow, and likely technical architecture from public evidence
- identify bugs, omissions, weak product decisions, and trust gaps
- produce an audit that is usable after 24 hours of autonomous work
- turn findings into an original competitor spec, not a proprietary copy

Constraints:

- Use public pages, public behavior, metadata, and lawful observation only.
- Do not attempt unauthorized access, scraping around auth, credential abuse, or hidden endpoints.
- Do not copy branding, copyrighted copy, or proprietary implementation verbatim.
- Rebuild the product from first principles using public requirements and better decisions.

Core files:

- `AUDIT.md`: rolling teardown of product, UX, stack, claims, bugs, and gaps
- `COMPETITOR_SPEC.md`: original product blueprint with parity and improvements
- `NEXT_ACTIONS.md`: what the next automated turn should do
- `RUN_PROMPT.md`: the exact loop instructions used by the autonomous runner
- `BLOCKERS.md`: only operator blockers that truly require help

Generated state:

- `workspace/state/amlproof/latest-summary.md`
- `workspace/state/amlproof/latest-summary.json`
- `workspace/state/amlproof/history.jsonl`
- `workspace/state/amlproof/raw/*`

Scripts:

- `workspace/scripts/amlproof-research.sh`
- `workspace/scripts/amlproof-once.sh`
- `workspace/scripts/amlproof-loop.sh`
- `workspace/scripts/amlproof-start.sh`
- `workspace/scripts/amlproof-stop.sh`
- `workspace/scripts/amlproof-install-cron.sh`
- `workspace/scripts/amlproof-uninstall-cron.sh`
- `workspace/scripts/amlproof-notify-blocker.sh`
