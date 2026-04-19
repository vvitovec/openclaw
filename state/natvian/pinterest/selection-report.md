# Natvian Selection Report

## Winners

TikTok winners are still diverse enough. The strongest visible set spans `ugc_like_story`, `voiceover_product_explainer`, `voiceover_comparison`, and `voiceover_story`, and the published record confirms both `product_hero_lane` and `comparison_lane` can win. That gives TikTok healthy spread across explanation, comparison, and story-led formats.

Pinterest is still not diverse enough at the live queue layer. The scored surface looks broad, with `product_hero`, `comparison_or_routine`, `soft_lifestyle`, and `education_card` represented in the factory output. But the actually ready set is only `serum-na-oboci-komu-se-vyplati` and `vanilkova-mlha-kabelka`, and both lean `soft_lifestyle`. So Pinterest diversity exists in scoring, but not in the next-publish pool.

One useful improvement is that published items now serialize as `published_consumed` instead of carrying a stale active quality gate. That makes the winner state cleaner, but it does not change the core selector issue, which is still lack of live-format spread on Pinterest.

## Weak Spots

Candidate selection is still too narrow on the Pinterest side.

The lane counts are balanced structurally, but usable depth is not. `education_card` looks stronger than it really is because multiple education candidates remain blocked by unpublished targets. `product_hero` still overstates its practical strength because `bb-krem-lehke-sjednoceni` is not publish-safe for Pinterest. Its active asset remains square, low-resolution, and tied to a pre-publish review state of `needs_revision`, even though the published record is now normalized correctly.

That leaves the practical Pinterest queue too dependent on `soft_lifestyle`. In a revenue-focused workflow, that is too narrow because softer inspirational winners should support the mix, not carry most of the immediate publish capacity.

TikTok is healthier, but there is still one drift risk. `voiceover_product_explainer` remains the easiest safe default whenever strong product media exists, so it could quietly dominate if the selector stops defending variety on purpose.

## Next Candidate Upgrades

The next lane to promote should be Pinterest `comparison_lane`, specifically through `comparison_or_routine`.

That is still the strongest next move because it adds real publish-layer diversity, keeps stronger commercial intent than another `soft_lifestyle` pick, and already has proof of fit from `deodorant-bezna-chyba`. It is the cleanest correction to the current Pinterest queue skew.

Second priority should be restoring a truly publish-safe Pinterest `product_hero` candidate, especially `bb-krem-lehke-sjednoceni`, but only after a real vertical asset replaces the current square low-resolution source. Right now it matters strategically, but it is still operationally fragile.

Third priority is to keep `soft_lifestyle` in rotation without letting it define the ready queue. It should remain one winner type inside the mix, not the default class for most immediately publishable Pinterest slots.

For TikTok, no lane reset is needed. The right selector posture is to preserve spread across `ugc_like_story`, `voiceover_story`, `voiceover_comparison`, and `voiceover_product_explainer`, while specifically resisting the tendency to let `voiceover_product_explainer` become the automatic winner every cycle.
