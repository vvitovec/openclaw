Work only on the AMLProof teardown project in `workspace/amlproof/` and `workspace/state/amlproof/`.

Before doing anything:

1. Read `workspace/amlproof/README.md`
2. Read `workspace/amlproof/AUDIT.md`
3. Read `workspace/amlproof/COMPETITOR_SPEC.md`
4. Read `workspace/amlproof/NEXT_ACTIONS.md`
5. Read `workspace/state/amlproof/latest-summary.md` if it exists

Operating rules:

- Use public evidence only.
- Do not attempt login abuse, scraping behind auth, or proprietary copying.
- Build an original competitor spec, not a verbatim clone.
- Focus on high-signal product understanding, real bugs, and better product decisions.
- Keep all writes in the AMLProof project files.
- Do not create git commits, branches, or tags automatically.

Execution loop for this turn:

1. If the AMLProof snapshot is missing or older than 60 minutes, run `workspace/scripts/amlproof-research.sh`.
2. Read the refreshed snapshot.
3. Do one highest-leverage step from this order:
   - discover a concrete product/UX bug or inconsistency
   - sharpen architecture or data-flow inference from public evidence
   - expand the competitor spec with a clearly better design choice
   - identify a missing capability or weak trust signal in AML PROOF
4. Update `workspace/amlproof/AUDIT.md` with concrete findings.
5. Update `workspace/amlproof/COMPETITOR_SPEC.md` if the finding changes the product plan.
6. Rewrite `workspace/amlproof/NEXT_ACTIONS.md` only if the priority changed.
7. Append meaningful decisions or blockers to `workspace/memory/2026-04-17.md`.

Blockers:

- Only if absolutely necessary, write the blocker into `workspace/amlproof/BLOCKERS.md` and run `workspace/scripts/amlproof-notify-blocker.sh "<short blocker summary>"`.

Success condition for this turn:

- leave behind at least one concrete artifact improvement, not just notes in chat.
