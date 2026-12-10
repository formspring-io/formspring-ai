---
description: Contact 360 - everything Formspring knows about one person (profile, consent, timeline, notes, follow-ups, duplicates). Read-only until you confirm writes.
argument-hint: <email or name>
---

# Formspring contact 360

Prerequisites: MCP `formspring` connected; `contacts:read`. Adding a note, a follow-up or merging needs `contacts:write`. Contacts need a Pro, Team or Scale plan: on Free the contact tools are not in the tool list and calling one fails as an unknown tool. If they are missing, tell me the plan that unlocks Contacts and stop.

Look up one contact using MCP tools only. The contact is the email or name I gave with the command ($ARGUMENTS); if I gave none, ask for it first (docs: https://formspring.io/docs/contacts/overview):

1. `list-contacts-tool` with `{q: "<email or name>", per_page: 10}` (`q` matches user id, exact email, name or company).
   - No match: say so, suggest a different spelling or the full email, and stop. Do not create a contact.
   - Several matches: show a table (name, email, company, source, last seen, `id`) and ask which one. Wait for my answer.
   - One match: continue with its `id` as `contact_id`.
   - An error like "You are not allowed to view contacts." or a missing `contacts:read` ability: say that the token or role has no access to contacts and stop.
2. `get-contact-tool` with `{contact_id}` — profile (name, email, company, city, phone, source, `last_seen_at`), segments and custom attributes. Show them as a short card.
3. `list-contact-consents-tool` with `{contact_id, per_page: 5}` — current marketing-email consent (granted or withdrawn), where it came from and when. Say plainly whether I may send this person marketing email.
4. `list-contact-timeline-tool` with `{contact_id, limit: 15, include_counts: true}` — the last 15 events across forms, funnels, surveys, bookings, orders, feedback, Desk conversations, notes and deal or lifecycle changes, newest first, plus counts per source.
5. `list-contact-notes-tool` with `{contact_id, per_page: 20}` — notes, pinned first (author, date, first line).
6. `list-tasks-tool` with `{contact: contact_id, view: "all"}` — open follow-ups for this contact (title, due date, assignee); mark overdue ones.
7. `list-contact-duplicates-tool` (no arguments) — keep only groups that contain this contact and list the other contacts in them with the matching signal (email, user id).
8. Summarise in 3-5 lines: who this is, how they engage, what is open, and one suggested next step.

Offer these follow-ups, each with the exact call and arguments, and run one only after I explicitly confirm that call:

- Add a note: `add-contact-note-tool` `{contact_id, body}` — show the exact `body` first. Notes are internal and never visible to the contact.
- Create a follow-up: `create-contact-follow-up-tool` `{contact_id, days, title}` — due 09:00 workspace time `days` from today, assigned to me; show `days` and `title` first.
- Merge duplicates: `merge-contacts-tool` `{contact_id, duplicate_ids}` (up to 10) — name the primary contact that is kept and each duplicate that is merged into it. The merge is queued and can be undone with `undo-contact-merge-tool`. Docs: https://formspring.io/docs/contacts/duplicates-and-merging

Do not call `add-contact-note-tool`, `create-contact-follow-up-tool`, `merge-contacts-tool`, `update-contact-tool`, `record-contact-consent-tool`, `send-contact-email-tool` or any other write tool until I explicitly confirm. Never change consent on my behalf.
