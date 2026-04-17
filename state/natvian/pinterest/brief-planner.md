# Natvian Brief Planner

## Priority Briefs

1. **Simple sensitive-skin routine, only if backed by a live public destination**
   - Lane: `routine_lane`
   - Format choice: Pinterest `comparison_or_routine`, TikTok `voiceover_routine`
   - Why this is next: trend-scout explicitly wants at least one fresh routine brief in the next cycle, but the workflow still says every pin needs a real destination and unpublished targets are already a bottleneck.
   - Product/destination coupling: use `jednoducha-rutina-citliva-plet` only if it can click through to a real live routine or product URL. Do not route this brief to `natvian.com` as a generic fallback.

2. **Brow serum, sparse-brow fit angle**
   - Lane: `ugc_like_story_lane`
   - Format choice: Pinterest `soft_lifestyle`, TikTok `ugc_like_story`
   - Why this is next: `serum-na-oboci-komu-se-vyplati` still leads both Pinterest and TikTok candidate sets, and it remains the strongest live diversification path outside the stale question-hook loop.
   - Product/destination coupling: point to the live brow-serum product page, framed around sparse spots, overplucked-brow recovery context, or reducing daily brow-pencil effort.

3. **Vanilla mist, transition-moment utility with tighter mobile-first copy**
   - Lane: `seasonal_or_context_lane`
   - Format choice: Pinterest `soft_lifestyle`, TikTok `voiceover_story`
   - Why this is next: trend-scout still wants one seasonal/context brief, and vanilla mist is the cleanest live fit if the next pass avoids the fragile handbag-repeat version.
   - Product/destination coupling: send directly to `https://natvian.com/product/organic-vanilla-mist`, with framing around commute refresh, desk reset, after-work reset, gifting, or a small daily ritual. Keep overlay and body copy short, complete, and easy to read on mobile.

4. **Natural deodorant adaptation education, only with a real explainer URL**
   - Lane: `education_lane`
   - Format choice: Pinterest `education_card`, TikTok `voiceover_education`
   - Why this is next: trend-scout explicitly calls for one fresh education brief, but the workflow still says education pins stay blocked until they point to a live public URL.
   - Product/destination coupling: use `prirodni-deodorant-adaptace` only if there is a real public explainer or live editorial URL. Do not point this brief at `natvian.com` just to satisfy lane balance.

5. **BB cream, lighter-coverage ordinary-day decision support**
   - Lane: `comparison_lane`
   - Format choice: Pinterest `comparison_or_routine`, TikTok `voiceover_comparison`
   - Why this is next: BB cream still matters commercially and the target is live, but it belongs in the mix only as a materially re-angled rework path, not as ready inventory.
   - Product/destination coupling: keep the destination on `https://natvian.com/product/bb-cream/`, but shift the brief away from `Kdy dává X smysl?` toward a clearer “lighter coverage is enough today” frame. Treat it as blocked until the asset becomes Pinterest-safe.

## TikTok Hooks

- "Citlivá pleť nepotřebuje deset kroků. Tohle je jednodušší rutina, která dává smysl jen když máš kam opravdu kliknout."
- "Tohle sérum na obočí dává největší smysl, když řešíš řídká místa nebo tě nebaví denní dokreslování."
- "Tělová mlha není jen do kabelky. Hodí se i na cestu domů, do práce nebo jako malý reset během dne."
- "Přírodní deodorant často neselže produktem, ale očekáváním v prvních dnech."
- "Kdy ti na normální den stačí lehčí krytí místo plného make-upu?"

## Pinterest Angles

- **Routine brief:** step-by-step vertical sequence with calm sensitive-skin framing, but only when the click lands on a real live destination.
- **Brow serum:** expectation-setting overlay logic focused on sparse brows or overplucked context, not another generic “for who is it worth it” question.
- **Vanilla mist:** utility-first lifestyle framing that shows a real transition moment, uses shorter complete copy, and stays readable on smaller screens.
- **Deodorant education:** myth-versus-expectation framing only when backed by a real public explainer URL, not a vague homepage.
- **BB cream:** ordinary-day decision support with a visibly different overlay and a new asset route, not a reused asset plus another question hook.

## Risks

- `blocked_publish_rate_limit=3` still limits near-term throughput, so the next briefs need meaningful framing changes rather than minor copy swaps.
- `blocked_target_unpublished=3` means routine and education are strategically desired but operationally fragile until live destinations exist.
- `education_card` is already over-allocated in the current format mix, so adding education without a live URL would worsen the blocked-inventory problem.
- The `Kdy dává X smysl?` hook family is stale across the queue and should not anchor the next batch.
- `soft_lifestyle` is close to saturation, so brow serum and vanilla mist need clearly different context cues or they will blur together.
- Vanilla mist is still viable, but the lane is fragile if overlay or body copy is incomplete, too long for small screens, or leaves brand framing fuzzy.
- BB cream queue state remains unreliable for publishing, because it still carries `needs_revision` quality state even when `render_ready` occasionally appears true. Treat it as blocked until the readiness contract is cleanly satisfied.
- Any fallback to `natvian.com` as a generic destination would violate the workflow rule that every pin should map to a real product or live public content URL.