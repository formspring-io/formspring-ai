# Formspring products: follow-up tools

Companion to the routing table in [SKILL.md](SKILL.md). Each section lists the tools to reach for after the entry tool. Call `get-*` / `list-*` tools to look up ids instead of guessing them.

## Forms

Command: `/formspring:create-form`, `/formspring:inbox-snapshot`.

`list-forms-tool`, `get-form-tool`, `update-form-tool`, `set-form-document-tool`, `publish-form-tool`. Submissions: `list-submissions-tool`, `get-submission-tool`.

## Surveys

Command: `/formspring:create-survey`.

`list-surveys-tool`, `update-survey-tool`, `set-survey-document-tool`, `publish-survey-tool`.

## Funnels

Command: `/formspring:create-funnel`, `/formspring:funnel-conversion-review`.

`list-funnels-tool`, `add-screen-tool`, `add-block-tool`, `update-funnel-tool`, `publish-funnel-tool`.

## Links

Command: `/formspring:create-link`, `/formspring:link-traffic-snapshot`.

`list-links-tool`, `update-link-tool`.

## Automations

Command: `/formspring:automation-health`.

`get-automation-config-tool` (valid triggers and step configs) before `create-automation-tool`; then `test-automation-tool`, `enable-automation-tool`, `list-automations-tool`, `get-automation-run-tool`, `replay-automation-run-tool`. Starters: `list-automation-templates-tool`, `install-automation-template-tool`.

## Bookings

Command: `/formspring:create-booking-page`.

`create-booking-page-tool` makes an unpublished draft (Mon-Fri 09:00-17:00). Then `update-booking-page-tool`, `publish-booking-page-tool`. Appointments: `approve-booking-appointment-tool`, `decline-booking-appointment-tool`, `cancel-booking-appointment-tool`. Calendars: `list-booking-calendars-tool`.

## Feedback

Command: `/formspring:feedback-triage`.

Boards: `list-feedback-boards-tool`, `update-feedback-board-tool`, `publish-feedback-board-tool`. Posts: `list-feedback-posts-tool`, `update-feedback-post-status-tool`, `merge-feedback-posts-tool`. Moderation: `approve-feedback-post-tool`, `reject-feedback-post-tool`. Roadmap and changelog: `get-feedback-roadmap-tool`, `create-feedback-announcement-tool`, `publish-feedback-announcement-tool`.

## Knowledge

Command: `/formspring:knowledge-gaps`.

A new help center is offline until enabled with `update-help-center-settings-tool`. Articles default to drafts; pass `status: "published"` to publish. Lookups: `list-help-centers-tool`, `list-knowledge-collections-tool`, `list-knowledge-articles-tool`, `search-knowledge-articles-tool`. Edits: `update-knowledge-article-tool`.

## Link-in-bio

Command: `/formspring:create-bio-page`.

`get-bio-page-tool`, `update-bio-page-tool` (blocks, theme, settings). Reuse short links from `list-links-tool` as blocks.

## Polls

Command: `/formspring:create-poll`.

Polls: `update-poll-tool`, `publish-poll-tool`, `get-poll-results-tool`. Live events: `add-poll-event-question-tool`, then `control-poll-event-tool` to run it; `get-poll-event-results-tool`, `moderate-poll-event-question-tool` for audience Q&A.

## Response Desk

Command: `/formspring:desk-snapshot`.

Threads: `get-desk-thread-tool`, `reply-desk-thread-tool`, `assign-desk-thread-tool`, `resolve-desk-thread-tool`. Saved replies: `create-desk-macro-tool`, `run-desk-macro-tool`. Labels: `create-desk-label-tool`. Routing: `create-desk-routing-rule-tool`.

## Contacts (capability)

Command: `/formspring:contact-360`.

Lookup: `list-contacts-tool` (`q`, `tag`, `owner`, `lifecycle_stage`), `get-contact-tool`, `list-assigned-contacts-tool`. History: `list-contact-timeline-tool`, `list-contact-notes-tool`, `list-contact-consents-tool`. Follow-ups: `list-tasks-tool` (`view`: mine, today, overdue, all, done), `create-contact-follow-up-tool`, `update-task-tool`. Notes: `add-contact-note-tool`, `pin-contact-note-tool`. Duplicates: `list-contact-duplicates-tool`, `merge-contacts-tool`, `undo-contact-merge-tool`. Consent: `record-contact-consent-tool` (only when the user asks). CRM objects and records: `list-crm-objects-tool`, `list-crm-records-tool`, `search-crm-records-tool`, `create-crm-record-tool`, `update-crm-record-tool`. Deals and companies: `list-deals-tool`, `list-companies-tool`.

## Agency (capability)

Command: `/formspring:agency-snapshot`.

State: `get-agency-settings-tool`, `get-agency-overview-tool`, `list-sub-accounts-tool`. Portal: `list-portal-clients-tool`, `invite-portal-client-tool`, `pause-portal-client-tool`, `resume-portal-client-tool`. Approvals: `list-approval-requests-tool`, `approve-approval-request-tool`, `reject-approval-request-tool`; inside a client workspace `list-client-approvals-tool`, `approve-client-deployment-tool`, `reject-client-deployment-tool`. Client reports: `list-client-report-schedules-tool`, `get-client-report-tool`, `create-client-report-schedule-tool`, `send-client-report-now-tool`.
