---
description: Start a GDPR data-broker removal campaign with the data-broker-removal skill
argument-hint: "[country, scope, or a broker you already know about — optional]"
---

Load the `data-broker-removal` skill, then begin its Step 1 interview.

Do not research, open broker portals, or draft letters before the user answers.
Send the complete numbered interview in one message, then stop and wait.

If arguments were supplied, treat them as context for the interview — for
example a country, a scope, or a broker the user already knows about — but still
ask every field. User arguments: $ARGUMENTS

If there are no arguments, ignore the placeholder and run the interview as
written.
