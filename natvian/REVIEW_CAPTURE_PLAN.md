# Natvian Review Capture Plan

Date: 2026-04-17

Goal: build real review infrastructure around products that already show completed-order signal, without fake social proof.

## Why this matters now

Natvian has 0 native product reviews. At the current traffic and order volume, that is a direct trust gap on product pages and at checkout.

## Priority products

1. BB krém
2. Přírodní deodorant, 40 ml
3. Sérum na obočí

These should receive the first review-request flow because they already appear in completed orders.

## Required operator checks

- confirm WooCommerce product reviews are enabled globally
- confirm star ratings and review blocks render on product pages
- confirm review schema is present in page source / SEO output
- confirm transactional email system available for post-purchase requests

## Review request flow

### Timing

- send first request 7 to 14 days after delivery, depending on product type
- do not send multiple nagging follow-ups until a basic one-step flow exists

### Message goals

- ask for an honest review, not a positive review
- make the ask product-specific
- keep the ask short and low-friction
- avoid incentives that create compliance or trust issues unless policy is clear

## Draft review-request copy

Subject idea:
- Jak vám sedí váš produkt od Natvian?

Body draft:
- Dobrý den, rádi bychom se zeptali, jak jste spokojená se svým produktem od Natvian.
- Pokud už jste ho vyzkoušela, krátká upřímná recenze nám pomůže zlepšit výběr i usnadnit rozhodování dalším zákaznicím.
- Budeme rádi za vaše skutečné zkušenosti.

## On-site support for review capture

Add on priority product pages:

- visible review section above or near related products
- simple prompt such as "Máte s produktem zkušenost? Napište krátkou recenzi."
- realistic expectation copy, so reviews align with how the product is presented

## Approval boundary

Safe now:
- drafting the workflow
- checking WooCommerce review settings
- checking schema visibility

Approval-gated:
- sending review request emails
- offering any incentive for reviews
- publishing new customer-facing copy if it changes live site content
