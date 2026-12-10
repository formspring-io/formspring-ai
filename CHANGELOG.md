# Changelog

## 1.2.9

- Contacts (CRM) and agency mode get routing and workflows. `skills/formspring/SKILL.md` and the Cursor rule have `contacts` and `agency` rows (trigger words, start tools, minimum calls from the server schemas, plan gates), and `skills/formspring/products.md` lists the follow-up tools.
- New `/formspring:contact-360 <email or name>`: profile, consent, recent timeline, notes, open follow-ups and likely duplicates for one contact. Notes, follow-ups and merges only after explicit confirmation.
- New `/formspring:agency-snapshot`: client overview, portal clients, pending approval requests and client approvals, client report schedules with the next send. Approvals and report sends only after confirmation per item; never turns agency mode on by itself.
- `scripts/check-product-coverage.sh` also covers workspace capabilities in `scripts/data/areas.txt` (kept out of the `--live` `/products/*` diff); `--self-test` adds a negative test for a missing area routing row.

## 1.2.8

- A slash-command workflow for every Formspring product; the coverage check fails when a product has no command (#8).

## 1.2.7

- Setup prompts use live kebab-case MCP tool names; the tool-name guard covers `prompts/` (#7).

## 1.2.6

- The skill routes all 11 Formspring products; product-coverage guard added (#6).

## 1.2.5

- Live kebab-case MCP tool names everywhere; tool-name guard added (#5).
