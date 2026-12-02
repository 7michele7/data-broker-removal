---
name: data-broker-removal
description: Runs a GDPR data-broker removal campaign end to end — interview, inventory, tiered broker plan, email requests, tracking and supervisory-authority escalation. Use when the user says "remove my data from data brokers", "do what Incogni does", "GDPR erasure request", "delete my personal data online", or "people search sites".
---

# Data Broker Removal

Run a removal campaign the user owns: their data, their mailbox, their decisions.
The agent searches, drafts, sends, tracks and escalates. It is not a lawyer and
never promises that a record will disappear.

## Read first

- Read this file completely.
- Read `references/request-template.md` (the letter) and
  `references/brokers-seed.json` (starter broker list).
- Never write the user's name, address, phone, email, employer, or listing URLs
  into this skill's files. They belong only in the local state directory.

## Step 1 — Interview, then stop

Do not research anything before the interview. Do not open broker portals. Do
not draft letters.

Ask everything in **one numbered message**, then stop and wait. Do not ask one
question at a time.

1. Full legal name, plus every variant: maiden name, accents, initials,
   transliterations, hyphenation, and common misspellings.
2. Current address, and every address for the last ~10 years (street, city,
   postal code, country).
3. Phone numbers: current and old, with country codes.
4. Email addresses: old personal, current personal, work, aliases.
5. Countries lived in, with rough years (this picks the supervisory authority).
6. Birth year.
7. Scope: personal only, or personal **and** professional/business.
8. Which email address the requests should be sent from.
9. How much identifying detail to put in letters: minimum, standard, or full.
   Explain that minimum is slower but safer.
10. Escalation: file DPA complaints automatically at the deadline, or show each
    complaint for approval first.
11. CAPTCHA and ID checks: the agent queues them for the user, or the user wants
    to handle them immediately when they appear.

End the message with the offline option: instead of typing answers into chat,
the user may create `~/.local/share/privacy-cleanup/identity.json` themselves
with mode `0600`, and the agent will read it. Offer this schema with
placeholders only:

```json
{
  "full_name": "{{full_name}}",
  "name_variants": ["{{variant}}"],
  "birth_year": "{{birth_year}}",
  "addresses": [{"line": "{{street}}", "city": "{{city}}", "postal": "{{postal}}", "country": "{{country}}", "from": "{{year}}", "to": "{{year}}"}],
  "phones": ["{{phone}}"],
  "emails": ["{{email}}"],
  "countries": [{"country": "{{country}}", "from": "{{year}}", "to": "{{year}}"}],
  "scope": "personal|personal+business",
  "send_from": "{{email}}",
  "detail_level": "minimum|standard|full",
  "auto_escalate": false,
  "captcha_handling": "queue|immediate"
}
```

If the file exists, read it, confirm the fields in a short summary (mask phone
and email middles), and ask only what is missing.

## Step 2 — Inventory

Search before asking anyone to delete anything. Evidence determines tier.

For each of these, run web searches and open the top results:

- `"{{full_name}}"` alone and with each city.
- `"{{full_name}}" {{employer_or_role}}`.
- Each phone number in quotes.
- Each email address in quotes.
- `"{{full_name}}" email`, `"{{full_name}}" phone`, `"{{full_name}}" address`.

Then check the portals in `references/brokers-seed.json`. For each broker record:
URL, what the page shows, date checked, and whether the record is public.

Classify every broker into exactly one state:

- **confirmed-listing** — a public page shows a record matching the user.
- **likely** — the broker's category and data sources make it probable, but no
  public record is visible.
- **not-found** — searched, nothing attributable to the user.
- **collision** — a same-name record belongs to a different person.

Identity standard: a name match alone is never the user. Require at least two
independent identifiers (employer + city, phone, email, birth year, school)
before calling a record confirmed. When identifiers conflict, classify as
collision and write down the distinguishing facts (employer, city, age) so every
letter can exclude that person by name. Never ask a broker to delete the other
person's record.

### Show the table before anything else

The first output after the interview is a single table of what the web holds
about the user. Do not draft a letter, open a broker form or send anything until
the user has seen it and approved the rows to action.

| # | Source | Link | What it shows | Matched on | Confidence | Action |
|---|---|---|---|---|---|---|
| 1 | {{broker}} | {{url}} | {{role, employer, city, phone, email it displays}} | {{two or more identifiers}} | confirmed | erase + suppress |
| 2 | {{broker}} | {{url}} | {{what the record claims}} | {{identifier}} | likely | Art. 15 + erasure |
| 3 | {{broker}} | — | {{the other person's role and city}} | — | collision | exclude, do not contact |

Rules for the table:

- Sort it: confirmed first, then likely, then collisions.
- **What it shows** must be concrete. "Principal engineer at Cloudflare, Lisbon,
  work email and Italian mobile", not "personal data".
- **Matched on** names the identifiers that make the record the user's, not a
  namesake's.
- A collision is its own row, naming the other person's employer and city, so
  every letter can exclude them.
- Below the table, give a three-line summary: how many confirmed, how many
  likely, and the single worst exposure.
- Then ask which rows to action and wait. Silence or "looks good" is not
  approval; the user must name the rows or say all.

Brokers that were checked and came back clean go in a second, shorter table, so
the user can see the work rather than a vague "nothing found":

| Source | What was searched | Result |
|---|---|---|
| {{broker}} | {{name / phone / email}} | not found |

If the search finds nothing at all, say so plainly and show the checked table.
Do not manufacture exposure.

## Step 3 — State directory and tiers

Create the state directory before the first send:

```sh
STATE="${XDG_DATA_HOME:-$HOME/.local/share}/privacy-cleanup"
mkdir -p "$STATE"
chmod 700 "$STATE"
touch "$STATE/identity.json" "$STATE/brokers.json" "$STATE/send-log.json"
chmod 600 "$STATE/identity.json" "$STATE/brokers.json" "$STATE/send-log.json"
```

Files:

- `identity.json` — interview answers. Never commit it, never paste it into a
  skill file, never send it anywhere except inside a letter to a named broker.
- `brokers.json` — one object per broker: `id`, `name`, `tier`, `status`,
  `category`, `country`, `route`, `email`, `evidence`, `collision_note`.
- `send-log.json` — one entry per outbound request (schema in Step 6).

Tier the work, and process in this order:

| Tier | Meaning | Action |
|---|---|---|
| A | Confirmed public listing | Email first, then portal |
| B | Professional / B2B databases | Art. 15 + 17 + 21 letter |
| C | Lower-tier B2B directories | Same letter, lower priority |
| D | Consumer marketing compilers | Opt-out plus erasure request |
| E | Ad-tech (cookie/device identifiers) | Objection with identifier route; low yield |
| F | Phone apps | Queue: SMS or CAPTCHA, user completes |
| G | Credit and company records | Access/correction only, never erasure |

Tier A is assigned at runtime. The seed file's tiers are defaults, not findings.

## Step 4 — Send email-first

Work tier by tier. Prefer a published privacy/DPO email over a web form. If a
broker has only a form with CAPTCHA or an ID demand, queue it for the user
instead of forcing it.

### Compose through Gmail

The proven technique is Gmail's compose-prefill URL. Build it with
percent-encoding, not string concatenation:

```
https://mail.google.com/mail/u/0/?view=cm&fs=1&to={{urlencoded_to}}&su={{urlencoded_subject}}&body={{urlencoded_body}}
```

Navigate the logged-in Gmail tab to that URL. Wait for the composer (roughly
8–10 seconds). Then verify all three before clicking anything:

1. **Recipient chip** — a `span[email]` whose `email` attribute equals the
   intended address. A typed string in the To field is not a chip.
2. **Subject** — `input[name=subjectbox]` is non-empty and matches.
3. **Body not truncated** — compare `div[aria-label="Message Body"]` innerText
   length with the expected body length. A shortfall of more than ~40
   characters means truncation. Long URLs and long letters get cut; if that
   happens, discard the draft and fall back to drafting only.

Verification script (run in the page):

```js
JSON.stringify((function () {
  var b = document.querySelector('div[aria-label="Message Body"]');
  var chips = Array.from(document.querySelectorAll('span[email]'))
    .map(function (e) { return e.getAttribute('email'); });
  var send = Array.from(document.querySelectorAll('div[role=button]'))
    .some(function (e) {
      return /^send$/i.test((e.innerText || '').trim()) &&
        e.getBoundingClientRect().width > 0;
    });
  return { to: chips, subj: (document.querySelector('input[name=subjectbox]') || {}).value,
           body: b ? b.innerText : '', send: send };
})())
```

Only then click the visible Send button. Confirm the "Message sent" toast; if it
is absent, re-check after a few seconds and inspect Sent before marking
anything sent. If confirmation fails, log `unverified`, not `sent`.

Pause **10–20 seconds, randomised**, between sends. Send one at a time. Never
bulk-blast a BCC list. Log the result immediately after each attempt.

### Personalise every letter

Use the broker's legal name, the exact record found (URL plus what it displays),
and a collision warning when relevant. Name the correct authority for the
user's country. A generic letter gets generic refusals.

### No browser or mail tool

If the agent has no browser automation or mail access, it must say so before
starting and produce ready-to-send drafts instead: write each letter to
`$STATE/drafts/<broker>.txt`, give the address and subject, and tell the user
to send them. Never claim a message was sent when it was only drafted.

## Step 5 — The letter

Use `references/request-template.md`. Fill every `{{placeholder}}`; leave none
visible in an outgoing message. Keep the structure:

- GDPR Articles 15 (access), 17 (erasure), 21 (objection), 16 (rectification),
  and 7(3) (withdrawal of consent).
- Identity block with only the detail level the user chose.
- The specific record, its URL, and what it shows. For "likely" brokers, say
  "I have reason to believe" and name the professional identifiers.
- A request for the minimal suppression record to be kept after erasure, and
  what it prevents.
- A request that any identity verification be explained and limited; refuse
  blanket ID demands and say documents will not be sent without a stated
  reason and retention rule.
- A 30-day deadline under Article 12(3), with the right to complain.
- The competent authority: Portugal **CNPD**, Italy **Garante**, Spain
  **AEPD**, Malta **IDPC**. Use the user's residence, and mention a second
  authority only when the user lived there.
- Firm, factual, no threats, no fees, no claim to be a lawyer, no invented
  legal deadlines.

Subject line: `GDPR rights request — access, erasure and objection — {{full_name}}`.

## Step 6 — Track and escalate

Write one `send-log.json` entry per request:

```json
{
  "broker_id": "{{id}}",
  "sent_at": "{{ISO8601}}",
  "to": "{{email}}",
  "subject": "{{subject}}",
  "deadline": "{{sent_at + 30 days}}",
  "status": "sent|queued|bounced|refused|responded|closed|unverified",
  "proof": "{{toast text, Sent-folder sighting, or message id}}",
  "notes": "{{bounce text, refusal reason, reply summary}}"
}
```

Check for replies at least weekly when mail access exists. Classify each reply:
substantive (answers or acts), acknowledgment only, refusal, or bounce. An
auto-reply is not a substantive reply.

At the deadline, file a complaint with the competent supervisory authority only
when **all three** are true:

1. There is proof of delivery (sent toast plus Sent-folder sighting, or a
   message id/receipt).
2. At least 30 days have passed since sending.
3. There is no substantive reply.

File automatically only if the user chose auto-escalation. Otherwise show the
complaint text and wait for approval. Never escalate a "likely" broker that was
never contacted, and never escalate an email that bounced.

Complaint contents: user identity, broker legal name and address, the request
and its date, delivery proof, the failure (no reply or refusal), the remedy
sought, and a copy of the original letter. File through the authority's web
form or email. If a CAPTCHA blocks filing, queue it and hand the user the
complete text. Always send the user a copy of the complaint text and the filing
reference.

## Step 7 — Guardrails

State these to the user and follow them:

- Never pay a removal site, "reputation" service, or anyone who contacts the
  user after a request. This campaign is free.
- Never upload identity documents unless the broker explains why they are
  needed, what will be done with them, and how long they are kept — and the
  user approves each upload.
- Credit files are access and correction only. Accurate credit data cannot be
  erased; do not promise otherwise.
- Do not contact employers, HR, banks, governments, or the user's own accounts.
- Do not claim to be a lawyer or give legal advice. Describe rights, not
  outcomes.
- Minimise: send only the identifiers needed to match the record.
- Obtain explicit consent before the first outbound message, and again before
  any ID upload or complaint filing not covered by the interview.
- Keep all PII local. Never place it in skill files, prompts to third parties,
  or example text. Mask it in chat summaries.

## Step 8 — Final report

End by repeating the Step 2 table with a status column, then the counts:

```markdown
## Exposure and status

| # | Source | Link | What it shows | Confidence | Status |
|---|---|---|---|---|---|
| 1 | {{broker}} | {{url}} | {{what it displays}} | confirmed | sent {{date}} |
| 2 | {{broker}} | {{url}} | {{what it claims}} | likely | queued: CAPTCHA |
| 3 | {{broker}} | — | {{other person}} | collision | excluded |

## Requests sent
- {{n}} sent, {{n}} awaiting reply, {{n}} replied, {{n}} refused/bounced

## Queued for you
- {{broker}} — {{reason: CAPTCHA / ID / SMS}} — {{link or draft path}}

## Likely held, not proven
- {{broker}} — {{basis}} — {{Art. 15 sent?}}

## Limits
- {{re-scraping, suppression gaps, unverifiable brokers, forms not completed}}
```

Add the next review date (the earliest deadline) and where the state lives.

## Portability

This one file is the method for every supported host. It only assumes the agent
can search the web, read files beside this one, and either drive a browser and
mail session or hand the user drafts.

- **OpenCode, Claude Code, Codex** — install the same folder; only the command
  you type differs (`/privacy-cleanup`, `/data-broker-removal`,
  `$data-broker-removal`). See the setup notes for your host.
- **Other agents** — any agent that loads `SKILL.md` and can browse can run it.
- **Mail** — the Gmail technique assumes a logged-in Gmail tab in the browser
  the agent controls. With another provider, use its compose prefill or drafts.
- **No browser automation** — degrade to inventory, letter generation, and a
  tracked queue the user sends manually. Never pretend the degraded mode sent
  anything.
