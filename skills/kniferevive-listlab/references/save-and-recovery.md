# Save, reconcile and continue

## Checkpoint before changing fields

Keep a private task record per item: source/original identity, product ID or create UUID, saved revision, intended field changes, original cover/gallery IDs, uploaded-file-to-attachment mapping, latest confirmed state and unresolved seller questions. Do not store credentials or session cookies in this record.

Use one editor/writer at a time for a product. Save or reconcile existing manual edits before running completion. Device-only Save progress is distinct from a website draft; an ended desktop batch is not proof that its listings were uploaded.

For a new API-created draft, retain the same native create idempotency identity across recovery. For an existing import, reuse its original/product binding instead of making a new original. Do not retry create with a new identity after losing the response.

## Successful write

Read the same listing back through its native editor/reader. Compare actual title, category, intended attributes, regular/sale price, quantity, shipping/return policies and attachment identities/order. Reopen the gallery and verify the cover and important label/defect views. A JSON parse, green toast, queued operation or local cache does not prove all fields persisted.

Native normalization can produce an equivalent decimal/term representation; compare meanings and identifiers rather than cosmetic formatting alone. If a custom term was created but association failed, reuse the confirmed term rather than creating another spelling.

## Errors and appropriate recovery

| Observation | Action |
|---|---|
| Optional attribute unclear | Leave it unknown, record the question and continue supported work. Do not mark the whole batch failed. |
| Required seller-only fact absent | Ask a concise question, save a draft/checkpoint if accepted, continue other items. Never infer inspection/testing/warranty from model specifications. |
| 401, 403 or expired sign-in/passkey | Use the normal sign-in/reapproval flow. Resume from the saved product after access returns. Do not copy browser cookies, collect passwords in chat or escalate privileges to bypass field locks. |
| Stale revision, location or policy conflict | Re-read the latest saved product plus relevant sub-revisions. Compare with the checkpoint. Merge unrelated current edits; ask only when both versions changed the same consequential field. Refresh the category/options before saving a merged version. |
| Network interruption, timeout or uncertain save | Read the same product and the existing operation/status record if supplied by that workflow. If saved, continue from it. If definitively rejected/unchanged, repair and retry against the current revision. If still indeterminate, hold further writes for that item and continue other items. |
| “New native value could not be verified” | Read the live term options and saved attribute association. Reuse any confirmed existing term. Do not automatically repeat term creation or choose an unrelated value. |
| Response is prose/HTML instead of JSON | Inspect status and content type. It may be a sign-in page, hosting challenge or an AI narrative. Do not treat it as a valid save result. A read-only research response can be requested again as structured output; a possibly submitted website write must be reconciled first. |
| Shipping/return choice missing | Re-open the full live policy list for the actual category. Do not invent a fourth option, use a remembered ID or change global configuration. |
| Save/publish button absent or disabled | Check the page state, readiness messages, current permissions, required fields and actual button location/scroll position. Do not remove disabled attributes, click hidden controls or skip validation. |

An item may need seller attention without an uncertain website write. Keep these states separate so an unanswered inspection question does not fence unrelated saves. Conversely, an unanswered save outcome cannot be solved just by obtaining more seller facts.

Do not repeat the same failing write unchanged. A retry requires a resolved cause or confirmed unchanged server state. Do not promise exact-once behavior beyond what the current native operation actually supports.

## Publication

Use native readiness against saved data. A local editor preview is not the publication check. If the user requested publication and the saved item is ready, perform the native publish action and read the result. A seller under review may get pending rather than publish; report that truthfully and do not change the seller's status.

Preserve a published item's status for scoped edits. Do not force it into draft as a safety default, or publish a draft simply because edits saved successfully.

Before ending a batch, provide a receipt for every selected item: confirmed saved product/state, editor link, photo preservation and remaining questions. Do not delete old batches, drafts, originals or attachments unless that deletion is separately requested.
