# Formspring products: follow-up tools

Companion to the routing table in [SKILL.md](SKILL.md). Each section lists the tools to reach for after the entry tool. Call `get-*` / `list-*` tools to look up ids instead of guessing them.

## Forms

`list-forms-tool`, `get-form-tool`, `update-form-tool`, `set-form-document-tool`, `publish-form-tool`. Submissions: `list-submissions-tool`, `get-submission-tool`.

## Surveys

`list-surveys-tool`, `update-survey-tool`, `set-survey-document-tool`, `publish-survey-tool`.

## Funnels

`list-funnels-tool`, `add-screen-tool`, `add-block-tool`, `update-funnel-tool`, `publish-funnel-tool`.

## Links

`list-links-tool`, `update-link-tool`.

## Automations

`get-automation-config-tool` (valid triggers and step configs) before `create-automation-tool`; then `test-automation-tool`, `enable-automation-tool`, `list-automations-tool`, `get-automation-run-tool`, `replay-automation-run-tool`. Starters: `list-automation-templates-tool`, `install-automation-template-tool`.

## Bookings

`create-booking-page-tool` makes an unpublished draft (Mon-Fri 09:00-17:00). Then `update-booking-page-tool`, `publish-booking-page-tool`. Appointments: `approve-booking-appointment-tool`, `decline-booking-appointment-tool`, `cancel-booking-appointment-tool`. Calendars: `list-booking-calendars-tool`.

## Feedback

Boards: `list-feedback-boards-tool`, `update-feedback-board-tool`, `publish-feedback-board-tool`. Posts: `list-feedback-posts-tool`, `update-feedback-post-status-tool`, `merge-feedback-posts-tool`. Moderation: `approve-feedback-post-tool`, `reject-feedback-post-tool`. Roadmap and changelog: `get-feedback-roadmap-tool`, `create-feedback-announcement-tool`, `publish-feedback-announcement-tool`.

## Knowledge

A new help center is offline until enabled with `update-help-center-settings-tool`. Articles default to drafts; pass `status: "published"` to publish. Lookups: `list-help-centers-tool`, `list-knowledge-collections-tool`, `list-knowledge-articles-tool`, `search-knowledge-articles-tool`. Edits: `update-knowledge-article-tool`.

## Link-in-bio

`get-bio-page-tool`, `update-bio-page-tool` (blocks, theme, settings). Reuse short links from `list-links-tool` as blocks.

## Polls

Polls: `update-poll-tool`, `publish-poll-tool`, `get-poll-results-tool`. Live events: `add-poll-event-question-tool`, then `control-poll-event-tool` to run it; `get-poll-event-results-tool`, `moderate-poll-event-question-tool` for audience Q&A.

## Response Desk

Threads: `get-desk-thread-tool`, `reply-desk-thread-tool`, `assign-desk-thread-tool`, `resolve-desk-thread-tool`. Saved replies: `create-desk-macro-tool`, `run-desk-macro-tool`. Labels: `create-desk-label-tool`. Routing: `create-desk-routing-rule-tool`.
