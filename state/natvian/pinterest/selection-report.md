# Natvian Selection Report

## Winners

Current winner mix is directionally healthy at the queue level, but less healthy at the publishable level.

Pinterest queue winners currently span four formats:
- `product_hero`: 2
- `soft_lifestyle`: 2
- `education_card`: 3
- `comparison_or_routine`: 1

TikTok queue winners are more format-diverse:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

What looks strongest right now:
- `serum-na-oboci-komu-se-vyplati` is the cleanest cross-platform winner. Pinterest `soft_lifestyle/story_hook` and TikTok `ugc_like_story/story_hook` feel differentiated and high-scoring.
- `deodorant-bezna-chyba` is a strong practical lane winner. The comparison framing works on both platforms and is one of the best proof points for non-generic product education.
- `vanilkova-mlha-kabelka` gives useful contextual variety. It broadens the mix beyond skincare utility into carry/use-case lifestyle.

My take: TikTok winner selection is diverse enough. Pinterest winner selection is only diverse enough on paper, because several non-product-hero lanes are blocked while the currently queued live item is another product-led BB cream pin.

## Weak Spots

- Publishable Pinterest winners are too narrow right now. The only currently queued Pinterest item is `bb-krem-lehke-sjednoceni`, and it is another `product_hero` winner with `existing_product_asset`.
- Candidate selection still leans too hard on repeated question-hook logic. Both platforms over-index on `question_hook` winners, which risks making the feed feel templated.
- Product-hero reuse is still too comfortable. `bb-krem-lehke-sjednoceni` and `hloubkove-cisteni-bez-agrese` both land on very similar Pinterest and TikTok winner patterns.
- Pinterest has format diversity in the queue, but operationally that diversity is fragile because all three `education_card` winners are blocked by unpublished targets.
- The current queued BB cream winner is not a great confidence signal for Pinterest quality selection. Its selected Pinterest strategy is `existing_product_asset`, while the quality review says `needs_revision`.
- Candidate breadth is decent by lane count, but not deep enough by visual risk. Too many winner paths still collapse back to safe product or soft-lifestyle treatments instead of promoting a stronger comparison, routine, or educational visual next.

## Next Candidate Upgrades

Promote these lanes next, in this order:

1. **Pinterest: comparison or routine visual lane**
   - Best reason: it is underrepresented among active winners and more likely to feel fresh than another product hero.
   - Best candidate direction: push a publishable comparison/routine winner similar to `deodorant-bezna-chyba`, but for a different product or routine problem.

2. **Pinterest: soft lifestyle with real use context**
   - Best reason: `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka` show that story/context framing adds diversity without drifting into fake UGC.
   - Best candidate direction: promote more “when this fits into your day” or “who this is for” concepts tied to hero products with completed-order signal.

3. **TikTok: keep story and comparison ahead of more explainers**
   - Best reason: TikTok already has enough `voiceover_product_explainer` coverage. The next gain comes from story-led or comparison-led cuts, not another calm explainer.
   - Best candidate direction: favor `ugc_like_story`, `voiceover_story`, or `voiceover_comparison` before adding another product explainer.

Concrete upgrade guidance for the selector:
- Penalize `existing_product_asset` harder on Pinterest when a selected winner already has quality or originality concerns.
- Penalize repeated `question_hook + product_hero` pairings once the lane already has recent coverage.
- Reward candidates that increase live publishable diversity, not just theoretical queue diversity.
- Prefer the next winner that is both publishable and lane-different from the most recent live Pinterest post.
- If choosing one format to promote next, choose **Pinterest comparison/routine** first, then **Pinterest contextual soft lifestyle**, then **TikTok story-led**.
