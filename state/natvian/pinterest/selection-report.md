# Natvian Selection Report

## Winners

The winner pool is still reasonably varied at the queue level, but not varied enough in practical next-publish readiness.

Pinterest winners currently span:
- `product_hero`: 2
- `soft_lifestyle`: 2
- `education_card`: 3
- `comparison_or_routine`: 1

TikTok winners are more resiliently diversified:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

Strongest winners right now:
- `serum-na-oboci-komu-se-vyplati` is still the best cross-platform winner. It gives Pinterest a stronger story-led `soft_lifestyle` angle and gives TikTok a true `ugc_like_story` lane.
- `deodorant-bezna-chyba` remains the healthiest proof point in the system. It is already published, high-quality, and shows that comparison framing beats default product-hero fallback.
- `vanilkova-mlha-kabelka` still adds useful contextual variety by broadening the mix into daily-use lifestyle instead of only product-benefit framing.

My read:
- TikTok winners are diverse enough for now.
- Pinterest winners are not diverse enough in practical terms, because there are still zero ready-to-queue items and one of the active product-led paths is stuck in `needs_asset_render` with a weak asset profile.

## Weak Spots

- Practical Pinterest diversity is weak. The queue looks broad, but there are no ready items, so the mix is less healthy than the format counts suggest.
- The selector still overuses `question_hook`, especially inside product-hero selections. That makes the system feel more templated than intentionally varied.
- `product_hero + question_hook + existing_product_asset` is still too sticky. `bb-krem-lehke-sjednoceni` and `hloubkove-cisteni-bez-agrese` are too similar structurally.
- `bb-krem-lehke-sjednoceni` is not a strong Pinterest winner in its current state. It is back in `needs_asset_render`, still flagged `needs_revision`, and still depends on a square catalog-style asset.
- Pinterest diversity is inflated by blocked `education_card` winners. They count in the winner mix, but they do not help near-term publishing until the targets are live.
- The internal recommendation to prefer `product_hero_lane` next is the wrong call. Recent fingerprints already include enough product-hero coverage, while comparison, contextual, and story-led lanes offer better diversification.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison or routine lane**
   - This should be promoted next.
   - It is underrepresented in the active mix and has the strongest validated proof through `deodorant-bezna-chyba`.
   - It is the best escape hatch from repetitive hero-product selection.

2. **Pinterest soft-lifestyle with context**
   - Promote more candidates shaped like `serum-na-oboci-komu-se-vyplati` or `vanilkova-mlha-kabelka`.
   - This gives the channel believable “who this is for” and “when this fits into the day” content without fake UGC drift.

3. **TikTok story-led or comparison-led before another explainer**
   - TikTok already has enough `voiceover_product_explainer` coverage.
   - The next useful gain comes from `ugc_like_story`, `voiceover_story`, or `voiceover_comparison`, not another calm explainer.

Selector upgrades that should be favored next:
- Penalize `existing_product_asset` harder on Pinterest when the asset is not vertical-native or still flagged `needs_revision`.
- Penalize repeated `product_hero + question_hook` pairings after recent coverage.
- Reward publishable diversity more than queue diversity on paper.
- Discount blocked `education_card` winners when judging current balance.
- If only one lane gets promoted next, choose **Pinterest comparison/routine** first. If a second lane gets promoted, choose **Pinterest soft-lifestyle/context**. For TikTok, prefer **story-led** before more explainers.
