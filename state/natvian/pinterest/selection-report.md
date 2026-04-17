# Natvian Selection Report

## Winners

The current winner mix is still healthier on TikTok than on Pinterest, but Pinterest is slightly better than the prior pass because published coverage is now broader.

Pinterest shows nominal format variety:
- `product_hero`: 2
- `comparison_or_routine`: 1
- `soft_lifestyle`: 2
- `education_card`: 3

Operationally, Pinterest is still constrained:
- zero items are ready to queue
- three candidates are blocked by unpublished targets
- three are blocked by publish rate limit
- published count is now `2`, which is better than before, but next-publish diversity is still thin

TikTok still has the stronger practical spread:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

Strongest current winners:
- `deodorant-bezna-chyba`, because it remains the clearest live proof that comparison framing works on both Pinterest and TikTok, with published status on both channels and the cleanest cross-platform format fit.
- `serum-na-oboci-komu-se-vyplati`, because it still adds real cross-platform variety with `soft_lifestyle` on Pinterest and `ugc_like_story` on TikTok.
- `vanilkova-mlha-kabelka`, because it adds contextual lifestyle coverage instead of another plain hero-product post.
- `bb-krem-lehke-sjednoceni`, only as evidence that hero-product coverage already exists. Its published status should not be mistaken for proof that it is the best next selection pattern.

Current judgment:
- TikTok winners are diverse enough.
- Pinterest winners are somewhat healthier than before because there are now two published items, not one.
- Pinterest is still not diverse enough in practical publish-next terms, because the available next options remain blocked, cooling down, or unpublished.

## Weak Spots

- Candidate selection is still too narrow around `product_hero` continuity, especially when paired with `question_hook` and `existing_product_asset`.
- `bb-krem-lehke-sjednoceni` remains the clearest selector weakness. It is still the selected Pinterest fallback at `78.0`, even though its review state still shows `quality_gate: needs_revision` with square, low-readiness creative characteristics.
- There is a workflow mismatch in the current state: the snapshot says `blocked by quality review: 0`, while the BB cream queue item still carries a failing review record. That means winner health looks cleaner at snapshot level than it really is at item level.
- Pinterest format diversity is inflated by `education_card` candidates that remain blocked behind unpublished targets.
- The selector is still overvaluing familiar hero-product continuity versus stronger live proof from comparison and contextual lanes.
- The trend-scout recommendation to prefer `product_hero_lane` next is still the wrong push. Recent publish fingerprints already show enough hero-product coverage, especially now that BB cream is published too.
- TikTok is healthier, but it should still avoid drifting into more `voiceover_product_explainer` picks just because existing assets are easiest to reuse.
- Real publishable diversity should matter more than theoretical queue variety.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison/routine lane**
   - This should still be promoted first.
   - `deodorant-bezna-chyba` remains the strongest live proof that comparison framing is differentiated, commercially useful, and already proven on both channels.
   - It is still underrepresented versus hero-product continuity in the selection logic.

2. **Pinterest soft-lifestyle/context lane**
   - Promote more candidates shaped like `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka`.
   - This gives Pinterest more believable use-case variety and a stronger non-hero visual rhythm.

3. **TikTok comparison/story before more explainers**
   - Prefer `voiceover_comparison`, `ugc_like_story`, and `voiceover_story` before another `voiceover_product_explainer`.

Selector upgrades that would improve winner quality:
- Penalize repeated `product_hero + question_hook + existing_product_asset` combinations after recent coverage.
- Penalize published winners that still carry weak review fingerprints, so “already published” does not become a false signal of future selection quality.
- Discount blocked `education_card` winners when judging current Pinterest diversity.
- Weight actual readiness and publishability more heavily than nominal format counts.
- Override trend-scout lane preference when recent publish fingerprints already show hero-product saturation.
- Reward lanes with live proof of differentiated performance, especially comparison and contextual variants.

Bottom line:
- TikTok winners are diverse enough.
- Pinterest is healthier than before, but candidate selection is still too narrow in practical next-publish terms.
- The next lane to promote should still be **Pinterest comparison/routine** first, then **Pinterest soft-lifestyle/context**.