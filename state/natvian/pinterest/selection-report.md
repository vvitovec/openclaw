# Natvian Selection Report

## Winners

The winner mix still looks broad on paper, but it is not broad enough in operational terms.

Pinterest winners currently span:
- `product_hero`: 2
- `comparison_or_routine`: 1
- `soft_lifestyle`: 2
- `education_card`: 3

TikTok winners remain more genuinely diversified:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

The strongest current winners are still:
- `deodorant-bezna-chyba`, because it is already published, clearly differentiated, and proves that comparison framing works better than another generic hero-product repeat.
- `serum-na-oboci-komu-se-vyplati`, because it adds real variety with `soft_lifestyle` on Pinterest and `ugc_like_story` on TikTok.
- `vanilkova-mlha-kabelka`, because it brings contextual lifestyle variety instead of another benefit-led product post.

My judgment:
- TikTok winners are diverse enough for this batch.
- Pinterest winners are still not diverse enough in practical publish-next terms, because there are zero ready items, three rate-limited items, three unpublished-target blockers, and the main active fallback path is still blocked by quality review.
- Pinterest diversity therefore still looks better in the abstract winner spread than in the actual usable queue.

## Weak Spots

- Candidate selection is still too narrow around `product_hero` logic, especially when paired with `question_hook` and `existing_product_asset`.
- `bb-krem-lehke-sjednoceni` is still a weak active Pinterest winner. It remains blocked by quality review, and it still depends on a product-hero structure that is already overrepresented.
- There is now a state-integrity problem: `bb-krem-lehke-sjednoceni` shows `render_ready: true` while still carrying `blocked_quality_review` and `quality_gate: needs_revision`. That directly conflicts with the workflow readiness contract and makes winner quality harder to trust.
- `education_card` winners still inflate Pinterest diversity on paper, but blocked unpublished targets mean they do not improve near-term output.
- The planner recommendation to prefer `product_hero_lane` next is still the wrong bias. Recent fingerprints already show enough hero-product coverage, while comparison and contextual lanes would improve real channel variety more.
- TikTok selection is healthier, but it should still avoid sliding back into more `voiceover_product_explainer` choices just because they are easy to ship.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison or routine lane**
   - This should still be promoted next.
   - It is underrepresented in practical Pinterest output.
   - `deodorant-bezna-chyba` remains the clearest proof that comparison framing is stronger and more differentiated than another product-hero repeat.

2. **Pinterest soft-lifestyle or contextual lane**
   - Promote more candidates shaped like `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka`.
   - This improves audience relevance and visual variety without drifting into fake UGC.

3. **TikTok story-led or comparison-led formats before more explainers**
   - TikTok does not need another `voiceover_product_explainer` first.
   - Prefer `ugc_like_story`, `voiceover_story`, or `voiceover_comparison` for the next meaningful TikTok lift.

Selection upgrades that would improve the mix:
- Penalize Pinterest candidates that depend on `existing_product_asset` when the active asset is already in a quality-review conflict.
- Penalize repeated `product_hero + question_hook` combinations after recent coverage.
- Discount blocked `education_card` winners when judging current winner diversity.
- Reward publishable diversity more than nominal queue diversity.
- Treat readiness-contract violations as a hard trust penalty in winner assessment until state is internally consistent again.

Bottom line:
- TikTok winners are diverse enough.
- Pinterest candidate selection is still too narrow in practical publishable terms.
- The next lane to promote should be **Pinterest comparison/routine** first, then **Pinterest soft-lifestyle/context**.