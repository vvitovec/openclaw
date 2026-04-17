# Natvian Selection Report

## Winners

The winner pool is moderately diverse on paper, but not diverse enough in what can actually move next.

Pinterest winners are split across four formats:
- `product_hero`: 2
- `soft_lifestyle`: 2
- `education_card`: 3
- `comparison_or_routine`: 1

TikTok winners are more balanced:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

Best current winners:
- `serum-na-oboci-komu-se-vyplati` is the strongest cross-platform pick. It gives Pinterest a story-led `soft_lifestyle` winner and TikTok a proper `ugc_like_story` lane.
- `deodorant-bezna-chyba` is still one of the healthiest selections overall. The comparison framing is practical, differentiated, and visually less generic than another hero-product pin.
- `vanilkova-mlha-kabelka` adds useful daily-context variety and keeps the mix from collapsing into only skincare-benefit messaging.

My read:
- TikTok winner diversity is good enough for now.
- Pinterest winner diversity is only partially real, because three `education_card` winners are blocked and the active queue still leans back toward safer product-led output.

## Weak Spots

- Pinterest live selection is too narrow. The currently queued Pinterest winner is still `bb-krem-lehke-sjednoceni`, a `product_hero` using `existing_product_asset`.
- The selector is overusing `question_hook`. That pattern appears too often across both platforms and starts to make the system feel templated.
- The selector is too tolerant of repeated `product_hero + question_hook + existing_product_asset` combinations. `bb-krem-lehke-sjednoceni` and `hloubkove-cisteni-bez-agrese` are too similar structurally.
- Pinterest diversity is overstated by blocked `education_card` winners. They count in the mix, but they do not help near-term publishing until their targets are live.
- `bb-krem-lehke-sjednoceni` remains a weak Pinterest winner despite `quality_gate: needs_revision`. That is a bad signal for winner quality control, even if the source image has trust signals.
- The internal trend recommendation to prefer `product_hero_lane` next looks wrong. Recent coverage already includes product-hero content, while comparison, routine, and contextual lanes would improve the mix more.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison or routine lane**
   - This should be promoted next.
   - It is underrepresented among active publishable winners and has already shown strong fit through `deodorant-bezna-chyba`.
   - It is the best way to avoid another repetitive hero-product selection.

2. **Pinterest contextual soft-lifestyle lane**
   - Promote more picks in the shape of `serum-na-oboci-komu-se-vyplati` or `vanilkova-mlha-kabelka`.
   - This lane broadens the feed with believable “who it fits” and “when to use it” content without drifting into fake UGC.

3. **TikTok story-led or comparison-led over another explainer**
   - TikTok already has enough `voiceover_product_explainer` coverage.
   - The next useful gain comes from `ugc_like_story`, `voiceover_story`, or `voiceover_comparison`, not another calm explainer.

Selector upgrades to push next:
- Penalize `existing_product_asset` harder on Pinterest when the selected asset is not vertical-native or is flagged `needs_revision`.
- Penalize repeated `product_hero + question_hook` pairings after recent coverage.
- Reward selections that improve publishable diversity, not just queue diversity.
- Discount blocked `education_card` winners when judging current format balance.
- If only one lane gets promoted next, choose **Pinterest comparison/routine** first. If a second gets promoted, choose **Pinterest soft-lifestyle/context**. On TikTok, prefer **story-led** over more explainers.
