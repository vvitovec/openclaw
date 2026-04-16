# Natvian Trust + Conversion Fixes

Date: 2026-04-17

This file captures the highest-leverage trust fixes to work before more traffic acquisition.

## Why this is first

Natvian currently shows:

- 0 native product reviews
- 6 failed orders vs 3 completed orders
- brand inconsistency between `Natvian` and `Nativan`
- no sales this month

At this stage, more traffic is less important than reducing confidence leaks.

## Fixes in execution order

### 1. Normalize brand naming everywhere

Goal: remove `Nativan` remnants across:

- site title / tagline
- homepage copy
- product page copy
- footer / contact blocks
- SEO title templates and meta descriptions
- social profile links and schema fields

Success signal:

- zero visible `Nativan` mentions on customer-facing pages

### 2. Add a real trust strip on homepage and hero product pages

Add a short trust block near the first CTA and near add-to-cart areas.

Use only claims Natvian can support:

- vegan products
- cruelty-free positioning
- selected products for sensitive skin, where supported
- shipping / payment clarity
- local support / store contact clarity

Avoid unsupported medical or skincare claims.

Suggested homepage strip:

- Vegan cosmetics
- Cruelty-free selection
- Fast, clear checkout
- Support for choosing the right routine

### 3. Create review capture infrastructure before asking for more traffic

Immediate steps:

- enable product reviews visibly on product pages if disabled
- confirm review schema output exists
- add post-purchase review request draft into operator docs
- prioritize review asks for products with completed-order evidence

Priority review targets:

- BB krém
- Přírodní deodorant
- Sérum na obočí

### 4. Reduce checkout anxiety on hero product pages

Add near add-to-cart:

- delivery / shipping expectation
- payment-method clarity
- returns / contact reassurance if policy exists
- a short FAQ for objections

### 5. Investigate failed orders by payment/shipping pattern

Needed operator checks:

- payment gateway used on failed orders
- shipping method shown on failed orders
- whether failures cluster on one device/country combo
- whether order values cluster below free-shipping threshold

## Draft copy directions

### Homepage reassurance block

- Nakupujete veganskou kosmetiku bez zbytečného chaosu.
- Vybíráme produkty s jemnějším profilem pro každodenní rutinu.
- Jasné dokončení objednávky, přehledná péče a méně náhodného balastu.

### Product-page reassurance bullets

- Vybraný produkt pro jednoduchou každodenní rutinu
- Přehledné použití a realistická očekávání
- Rychlá pomoc při výběru vhodného produktu

## Approval-gated items

Need Viktoor approval or external access before:

- contacting past customers for reviews
- publishing new homepage or product-page copy
- changing payment or shipping policy copy without confirming policy details

## Best next implementation task

Start with a brand consistency sweep plus one reusable trust block for homepage + hero product templates.
