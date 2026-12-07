---
description: Create a Formspring booking page as an unpublished draft, configure it, publish only after confirmation.
disable-model-invocation: true
---

# Create a Formspring booking page

Prerequisites: MCP `formspring` connected; `bookings:read`, `bookings:write`; publishing needs `bookings:publish`. Bookings need a Pro or Team plan; if the booking tools are missing, explain the upgrade and stop.

## Steps

1. Collect: title, meeting length in minutes, timezone (IANA, e.g. `Europe/Berlin`), weekly availability, meeting location (video, phone, in person, custom), whether new bookings need approval, and buffers or minimum notice.
2. `create-booking-page-tool` with `{title, duration_minutes, timezone}`. It creates an **unpublished draft** with Monday-Friday 09:00-17:00 availability. Note the `public_id`.
3. `list-booking-calendars-tool` — show connected calendars and Zoom status. If the user wants Google or Zoom, give them the `connect_urls` to open in a browser; never ask for credentials in chat.
4. `update-booking-page-tool` with `booking_page_id` and only the fields to change (`availability_rules`, `location_type`, `location_detail`, `requires_confirmation`, `buffer_before_minutes`, `buffer_after_minutes`, `min_notice_minutes`, `description`, ...). `availability_rules` replaces the whole schedule, so send every weekly window.
5. Summarize the draft: title, length, timezone, availability, location, approval setting, connected calendar, share URL.
6. Ask whether to publish. Only after I explicitly confirm, call `publish-booking-page-tool` with `{booking_page_id}` and return the public link.

Do not call `publish-booking-page-tool` until I confirm. The draft stays private until then.
