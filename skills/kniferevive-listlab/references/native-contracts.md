# Native ListLab integration reference

Contract observations from ListLab 1.17.1 source inspected December 1, 2026. These are discovery hints, not permission to call every route. Read the active tool/UI and live schema first: this repository's older WordPress overlays can lag production.

## Transport choice

Prefer an available authenticated ListLab connector or existing desktop/import bridge with its current documented request contract. When the agent only has computer controls, use the native editor. Do not turn browser access into an undocumented API/credential extraction route; follow the control tool's allowed APIs and upload mechanism.

ListLab seller APIs require an authorized seller session and ownership. Browser nonces, bearer tokens or pairing credentials are secrets: use only the approved current session/transport and never place them in this public skill, screenshots, URLs, logs or GitHub. The ordinary seller editor does not provide unrestricted administration of other sellers.

The private administrator maintenance workspace has separate permissions and can restrict prices/sales/media. Its entry point and session must come from the owner/authorized tool; this reference intentionally does not publish that private URL or privileged endpoint contract.

## Observed seller routes

Base: `https://kniferevive.com/wp-json/kniferevive/v1`

| Route | Observed purpose |
|---|---|
| GET `/listings` | Current seller's paginated active/draft/hidden inventory; verify tab/search parameters. |
| GET `/listings/{id}` | Owned product DTO/readback. |
| GET `/listings/schema?category_id=…` | Category/subcategory choices, native attributes/options, conditions, shipping policies, returns and category profiles. A collection can also affect fields. |
| POST `/media` | Native image upload, multipart field `file`; returns the attachment identity. |
| POST `/listings` | Native full draft creation with the supported client UUID. |
| PUT `/listings/{id}` | Native full editor save, not a generic partial patch. |
| PATCH `/listings/{id}/quick-edit` | Supported simple-product fields only; observed price/quantity and expected revision contract. |
| PATCH `/listings/{id}/quick-fix` | Supported workflow field repair; inspect the current allowlist. |
| POST `/listings/readiness` | Saved publication readiness for a bounded selection. |
| GET `/listings/{id}/workflow-status` | Product/readiness state, not necessarily every import bridge's separate operation state. |
| POST `/listings/{id}/publish` | Native readiness, permission and status transition. |

Discover actual methods/fields before using them. A bridge may additionally expose its own revision or operation reconciliation; do not interchange token types or assume a listing workflow-status response settles every media/import operation.

## Payload traps

The full writer defaults some omitted fields to empty/zero. **Do not send a small edit as a partial PUT.** Use the native UI, a supported field-scoped operation, or a complete current writable form payload built from the exact live contract. Preserve unrelated gallery, attributes, descriptions, prices, stock, policies and location data.

The reader DTO and writer payload are not interchangeable. Observed examples:

| Reader | Writer concept, when supported |
|---|---|
| `featured_image.id` | `featured_image_id` |
| `gallery[].id` | `gallery_ids`, preserving intended order and existing photos |
| `shipping_policy` | `shipping_policy_id` |
| `return_policy` | `return_policy_id` |
| `dimensions.length/width/height` | Separate writable dimension fields in the inspected editor contract |
| `workflow_revision` | The exact route's expected-revision field; not a universal revision token |

Attributes normally carry native taxonomy term IDs (including `product_brand`); do not send invented IDs or arbitrary text arrays where term IDs are required. Custom-value creation follows the current native editor's supported mechanism, then reads the created term back.

Image handler observations: readable JPEG, PNG and WebP were accepted and the WordPress upload limit was enforced. Gallery count/size limits must come from the current editor/handler. A successful attachment upload is separate from associating that attachment with a saved listing.

`client_uuid` supports native create recovery for the seller. It is not a promise that every mutation/media upload is idempotent. Workflow, import-agent, shipping and location revisions are separate contracts; never clear a conflict token to make an update pass. The native duplicate action establishes a new item's revision state—use it instead of copying the original item's old tokens.

No raw database writes, product-meta shortcuts or vendor patches belong in this skill. Do not replace production ListLab from the older overlays in this repository as part of completing listings.
