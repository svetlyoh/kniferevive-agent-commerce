# Intelligent pricing and shipping

## Decide which authority applies

The user's current instructions and existing saved listing take precedence. Next use the seller's current saved category/policy configuration and the exact import pricing contract when this is an imported item. Do not turn an example from a previous task into a permanent pricing rule.

The repository includes a separate `docs/listlab-completion-agent-prompt.md` with an owner's import markup and return-policy run instructions. Apply that file only when the current task invokes/adopts it or the user has already made those rules applicable. Do not apply its markup twice, price an already-marked-up draft again as source cost, or use its thresholds for every unrelated local listing.

## Price

- For edits, preserve regular price, sale price, scheduled sales and timed offers unless changing them is in scope. An unrelated description/photo repair does not authorize repricing an active listing.
- If the user gives a price, use it. If they authorize intelligent pricing, compare exact or closely comparable items with the same model, variant, condition, included accessories and quantity. Prefer recent completed/sold evidence when accessible; identify asking prices as asking prices.
- Aim for a few useful comparables rather than a large scrape. Record source, date, currency, item price and known shipping separately. Explain material condition/accessory differences and whether a product is rare or an ordinary replacement.
- Suggest a defensible range and select a draft price within the user's floor/ceiling or configured pricing rule. State the basis and any low-confidence estimate. If public pricing was authorized with those bounds, proceed; do not ask for the same approval again.
- If no reliable comparables, pricing rule or authorized estimate exists, ask the user for a target/range while completing the rest of the draft. Do not invent acquisition cost or enter zero as a placeholder purchasable price.
- Use the store's actual currency and units. Do not introduce a sale, discount, MSRP, fee adjustment or “free shipping” just to make a price look attractive. Genuine MSRP is a distinct sourced reference, not the previous selling price.

## Shipping

Read the complete native shipping-policy list for the effective category and seller. Scroll/search a virtualized dropdown and handle pagination; the first three visible options are not the full policy catalogue. Select by the live policy identity and label, not a guessed ID or remembered price.

Evaluate:

1. Actual product type, packed weight/dimensions, fragility and included accessories.
2. Policy scope: carrier/service, flat or calculated buyer charge, permitted destinations, handling estimate and pickup restrictions.
3. Category/seller eligibility and any existing user shipping preference.
4. Whether packaging estimates or a destination-dependent quote still need confirmation.

Prefer the compatible existing category/seller default when it is clear and within the user's instructions. Preserve an explicitly selected policy on an existing listing unless changing it is requested or it is invalid after a category change. Do not choose the cheapest advertised amount if the item/package does not fit that policy.

For missing package measurements, use a seller/configured estimate only if that estimate applies to this kind of item; label it as estimated. Do not apply a small knife or die-cast parcel default to a computer, framed artwork or another oversized item. Ask for packed measurements when they materially change the available policy or cost. Product length is not package length.

Selecting a listing shipping policy does not purchase a carrier label. Do not buy postage or create a label to test this selection. A buyer-facing shipping charge is not necessarily the seller's future label cost.

## Returns and listing mode

Choose an existing category-eligible return policy from the live list. Reuse a seller's existing choice or an explicitly applicable instruction. If the choice changes the buyer's terms and no preference/default is authorized, ask rather than silently choosing the most generous or restrictive option. Do not create or edit site-wide policies to complete a listing.

Treat a return cost as the policy actually describes it; a generic seller fee is not automatically postage. Native eligibility/readiness rules remain authoritative.

Keep Trade Desk sourcing mode separate from inventory. Do not toggle an ordinary listing into request-only mode, claim ownership/availability of a locally sourced item, or confirm sourcing/media permissions unless the user's task and facts support that action. Preserve the native import default for an existing Facebook-origin draft and surface any conflict with the requested selling mode.
