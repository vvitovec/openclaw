# Natvian Selection Report

## Winners

The current winner mix is still stronger on TikTok than on Pinterest.

Pinterest has nominal variety on paper:
- `product_hero`: 2
- `comparison_or_routine`: 1
- `soft_lifestyle`: 2
- `education_card`: 3

But the practical winner mix is weaker than that count suggests:
- zero items are ready to queue
- three Pinterest candidates are blocked by unpublished targets
- three are rate-limited
- one, `bb-krem-lehke-sjednoceni`, is blocked by quality review

TikTok still has the healthier operational spread:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

Strongest current winners:
- `deodorant-bezna-chyba`, because it is still the clearest proof that comparison framing works across both channels and is the only item already published on both Pinterest and TikTok.
- `serum-na-oboci-komu-se-vyplati`, because it adds real cross-platform variety with a stronger Pinterest `soft_lifestyle` angle and TikTok `ugc_like_story` fit.
- `vanilkova-mlha-kabelka`, because it adds contextual, lifestyle-led coverage instead of repeating another straightforward hero-product post.

Current judgment:
- TikTok winners are diverse enough.
- Pinterest winners are still not diverse enough in practical publish-next terms.
- Pinterest diversity is being overstated by blocked and cooling-down candidates, not by actually available next publishes.

## Weak Spots

- Candidate selection is still too narrow around `product_hero` continuity, especially when paired with `question_hook` and `existing_product_asset`.
- `bb-krem-lehke-sjednoceni` remains the clearest weak point. It is still the selected Pinterest fallback at `78.0` even though its active asset is not publish-safe.
- That BB cream path is still blocked by quality review, with `render_ready: false`, `quality_gate: needs_revision`, square aspect ratio, and low effective readiness for Pinterest.
- This means the current selector is still overvaluing a familiar hero-product path versus stronger lane proof that already exists in comparison and contextual winners.
- Pinterest format diversity is inflated by `education_card` candidates that remain blocked behind unpublished targets.
- The trend-scout recommendation to prefer `product_hero_lane` next is still the wrong push. Recent publish fingerprints already show enough hero-product coverage and better evidence from other lanes.
- TikTok is in better shape, but it should still avoid drifting toward more `voiceover_product_explainer` picks just because existing video assets are easiest to reuse.
- Real publishable diversity should matter more than theoretical queue variety.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison/routine lane**
   - This should still be promoted first.
   - It has the strongest live proof through `deodorant-bezna-chyba`.
   - It is more differentiated and commercially useful than another hero-product repeat.

2. **Pinterest soft-lifestyle/context lane**
   - Promote more candidates shaped like `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka`.
   - This gives Pinterest more believable, scroll-stopping variety without resorting to fake UGC or generic beauty filler.

3. **TikTok comparison/story before more explainers**
   - Prefer `voiceover_comparison`, `ugc_like_story`, and `voiceover_story` before another `voiceover_product_explainer`.

Selector upgrades that would improve winner quality:
- Penalize repeated `product_hero + question_hook + existing_product_asset` combinations after recent coverage.
- Penalize fallback winners that are blocked by quality review or still missing a publish-safe active asset.
- Discount blocked `education_card` candidates when judging current Pinterest diversity.
- Weight actual readiness and publishability more heavily than nominal format counts.
- Override trend-scout lane preference when recent publish fingerprints already show hero-product saturation.
- Reward lanes with live proof of differentiated performance, especially comparison and contextual variants.

Bottom line:
- TikTok winners are diverse enough.
- Pinterest candidate selection is still too narrow in practical terms.
- The next lane to promote should be **Pinterest comparison/routine** first, then **Pinterest soft-lifestyle/context**.