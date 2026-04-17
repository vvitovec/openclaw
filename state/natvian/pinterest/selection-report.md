# Natvian Selection Report

## Winners

The current winner mix is still stronger on TikTok than on Pinterest.

Pinterest has nominal format spread:
- `product_hero`: 2
- `comparison_or_routine`: 1
- `soft_lifestyle`: 2
- `education_card`: 3

TikTok has the healthier practical spread:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

Best current winners:
- `serum-na-oboci-komu-se-vyplati`, because it adds true cross-platform variety with `soft_lifestyle` on Pinterest and `ugc_like_story` on TikTok.
- `deodorant-bezna-chyba`, because comparison framing is still one of the clearest differentiated commercial angles in the set.
- `vanilkova-mlha-kabelka`, because it gives contextual lifestyle coverage instead of repeating another plain hero-product post.

My judgment:
- TikTok winners are diverse enough.
- Pinterest winners are not diverse enough in practical publish-next terms.
- The queue still has zero ready items, three unpublished blockers, three rate-limited items, and one quality-review blocker.
- That means Pinterest diversity looks better in theory than in publishable output.

## Weak Spots

- Candidate selection is still too narrow around `product_hero` choices, especially when paired with `question_hook` and `existing_product_asset`.
- `bb-krem-lehke-sjednoceni` is still the main weak point. It remains the active fallback even though it is blocked by quality review and structurally repetitive.
- The readiness contract is still weakly enforced. `bb-krem-lehke-sjednoceni` shows `render_ready: true` while the active asset also has `quality_gate: needs_revision` and queue status `blocked_quality_review`.
- Pinterest winner diversity is overstated by blocked `education_card` entries. They count in the format mix but do not help near-term publishing while their targets remain unpublished.
- The selector still seems to overvalue safe truthful hero-product coverage over stronger comparison, routine, and contextual options.
- TikTok is healthier, but it should avoid drifting into more `voiceover_product_explainer` winners just because those are easy to ship.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison/routine lane**
   - This should be promoted next.
   - It is underrepresented in practical Pinterest output.
   - `deodorant-bezna-chyba` is still the clearest proof that comparison framing is more differentiated than another hero-product repeat.

2. **Pinterest soft-lifestyle/context lane**
   - Promote more candidates shaped like `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka`.
   - This improves believable use-case variety without relying on fake UGC signals.

3. **TikTok story-led or comparison-led formats before more explainers**
   - Prefer `ugc_like_story`, `voiceover_story`, or `voiceover_comparison` before another `voiceover_product_explainer`.

Selector upgrades that would improve quality:
- Penalize repeated `product_hero + question_hook` combinations after recent coverage.
- Penalize Pinterest candidates that depend on the active `existing_product_asset` when that asset is not publish-safe.
- Apply a hard trust penalty when readiness fields conflict with quality-review state.
- Discount blocked `education_card` winners when judging current winner diversity.
- Reward publishable diversity more than nominal queue diversity.

Bottom line:
- TikTok winners are diverse enough.
- Pinterest candidate selection is still too narrow in practical terms.
- The next format/lane to promote should be **Pinterest comparison/routine** first, then **Pinterest soft-lifestyle/context**.