# Natvian Selection Report

## Winners

The current winner mix is still healthier on TikTok than on Pinterest.

Pinterest shows nominal format variety:
- `product_hero`: 2
- `comparison_or_routine`: 1
- `soft_lifestyle`: 2
- `education_card`: 3

TikTok still has the stronger practical spread:
- `voiceover_product_explainer`: 2
- `voiceover_comparison`: 2
- `ugc_like_story`: 1
- `voiceover_routine`: 1
- `voiceover_education`: 1
- `voiceover_story`: 1

Strongest current winners:
- `deodorant-bezna-chyba`, because it is the clearest live proof that comparison framing works on both Pinterest and TikTok, with published status on both channels and a strong visual/format match.
- `serum-na-oboci-komu-se-vyplati`, because it adds real cross-platform variety with `soft_lifestyle` on Pinterest and `ugc_like_story` on TikTok.
- `vanilkova-mlha-kabelka`, because it adds contextual lifestyle coverage instead of another plain hero-product post.

Current judgment:
- TikTok winners are diverse enough.
- Pinterest winners are still not diverse enough in practical publish-next terms.
- The queue still has zero ready items, three unpublished blockers, three rate-limited items, and one quality-review blocker.
- So Pinterest diversity is still inflated by blocked or temporarily unusable winners rather than truly available next-publish options.

## Weak Spots

- Candidate selection is still too narrow around `product_hero` choices, especially when combined with `question_hook` and `existing_product_asset`.
- `bb-krem-lehke-sjednoceni` remains the main weak point. It is still the active Pinterest fallback even though it is blocked by quality review and has no publish-safe asset ready.
- The readiness contract is now more honest because `render_ready` is `false`, but the selector is still overcommitting to the same low-leverage fallback instead of shifting priority to stronger lanes.
- The active BB cream asset is also under review cooldown, so the system already knows this path is unchanged and weak. That makes repeated winner preference here even less justified.
- Pinterest format diversity is overstated by `education_card` candidates that remain blocked behind unpublished targets.
- The current selector bias still favors safe hero-product continuity over stronger comparison, routine, and contextual winners.
- TikTok is healthier, but it should still avoid drifting into more `voiceover_product_explainer` picks just because they are easiest to ship from existing assets.
- The trend-scout recommendation to prefer `product_hero_lane` next is still the wrong push. Recent publish fingerprints already show enough hero-product coverage.

## Next Candidate Upgrades

Priority order for promotion:

1. **Pinterest comparison/routine lane**
   - This should still be promoted next.
   - It is underrepresented in practical Pinterest output.
   - `deodorant-bezna-chyba` is still the clearest evidence that comparison framing is more differentiated and commercially useful than another hero-product repeat.

2. **Pinterest soft-lifestyle/context lane**
   - Promote more candidates shaped like `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka`.
   - This gives Pinterest more believable use-case variety without leaning on fake UGC patterns.

3. **TikTok story-led or comparison-led before more explainers**
   - Prefer `ugc_like_story`, `voiceover_story`, or `voiceover_comparison` before another `voiceover_product_explainer`.

Selector upgrades that would improve quality:
- Penalize repeated `product_hero + question_hook + existing_product_asset` combinations after recent coverage.
- Penalize fallback winners that are still blocked by quality-review cooldown and unchanged-asset cache state.
- Discount blocked `education_card` winners when judging current winner diversity.
- Reward publishable diversity more than nominal queue diversity.
- Apply a stronger penalty when a weak fallback keeps winning despite better live proof from other lanes.
- Override trend-scout lane preference when recent publish fingerprints already show sufficient hero-product saturation.

Bottom line:
- TikTok winners are diverse enough.
- Pinterest candidate selection is still too narrow in practical terms.
- The next format or lane to promote should be **Pinterest comparison/routine** first, then **Pinterest soft-lifestyle/context**.