# Data Broker Removal

A portable agent skill that runs a GDPR data-broker removal campaign for one
person, end to end: interview, inventory, tiered broker list, personalised
erasure requests, tracking, and escalation to a data-protection authority.
In effect — Incogni, but free, run locally by your own agent.

One universal method, three front doors: **OpenCode**, **Claude Code**, and
**Codex**. The skill file is identical everywhere; only the install path and the
command you type change.

The package contains no personal data. Everything a campaign learns stays in a
local state directory with mode `0600`.

## What you need

- OpenCode V2, Claude Code, or Codex. Any other agent that can load a
  `SKILL.md` and search the web also works.
- For sending: browser automation with a logged-in Gmail tab, or another mail
  tool. Without it the skill still works, but only produces drafts and a queue.
- About 30–60 minutes for the interview and inventory, then a few minutes a week.

## Install

```sh
git clone https://github.com/7michele7/data-broker-removal.git
cd data-broker-removal
./install.sh
```

With no argument the installer detects which hosts you have and installs for
each. To be explicit:

| Host | Command | Installs to |
|---|---|---|
| OpenCode V2 | `./install.sh opencode` | `~/.config/opencode/skills/data-broker-removal/` + `~/.config/opencode/commands/privacy-cleanup.md` |
| Claude Code | `./install.sh claude` | `~/.claude/skills/data-broker-removal/` + `~/.claude/commands/privacy-cleanup.md` |
| Codex | `./install.sh codex` | `~/.agents/skills/data-broker-removal/` |
| All three | `./install.sh all` | the three locations above |

Then run the campaign:

| Host | Invoke |
|---|---|
| OpenCode | `/privacy-cleanup` |
| Claude Code | `/privacy-cleanup` or `/data-broker-removal` |
| Codex | `$data-broker-removal` (or pick it in `/skills`) |

Plain language works too: "remove my data from data brokers", "do what Incogni
does", "GDPR erasure request", "delete my personal data online", "people search
sites".

Per-host details, manual copy commands, project-scope installs, and reload
behaviour are in [`setups/opencode/`](setups/opencode/README.md),
[`setups/claude/`](setups/claude/README.md), and
[`setups/codex/`](setups/codex/README.md).

## What happens

1. **Interview.** One numbered message covering name variants, addresses for
   ~10 years, phones, emails, countries and years, birth year, personal vs
   business scope, sending address, detail level, escalation preference, and
   CAPTCHA/ID handling. The agent then stops and waits. You can instead fill
   `~/.local/share/privacy-cleanup/identity.json` yourself.
2. **Inventory.** Web searches for the name, each phone, and each email; checks
   of broker portals; every broker classified as confirmed listing, likely, not
   found, or same-name collision. A name match alone is never treated as you.
3. **State and tiers.** Local `identity.json`, `brokers.json`, and
   `send-log.json`, all `0600`, under `~/.local/share/privacy-cleanup/`.
   Brokers are tiered A–G, from confirmed listings to credit files.
4. **Send.** Email-first. Each message is composed through Gmail's prefill URL,
   verified in the page (recipient chip, subject, untruncated body), sent with a
   real click, and confirmed by the "Message sent" toast. Sends are paced and
   logged. Letters name the broker, the exact record, and any collision risk.
5. **Letter.** GDPR Articles 15, 17, 21, 16 and 7(3); the specific record;
   suppression-record question; a limit on identity verification; a 30-day
   deadline under Article 12(3); the right authority for your country.
6. **Track and escalate.** Deadlines are logged. At +30 days the agent files a
   complaint with the competent authority only if you chose that, and only with
   proof of delivery, 30 days elapsed, and no substantive reply. You get a copy.
7. **Report.** Confirmed listings, sent, queued for you, likely held, and limits.

## Repository layout

```
universal/
  SKILL.md                      the method — identical for every host
  references/request-template.md
  references/brokers-seed.json
setups/
  opencode/README.md
  opencode/commands/privacy-cleanup.md
  claude/README.md
  claude/commands/privacy-cleanup.md
  codex/README.md
  codex/agents/openai.yaml
install.sh                      auto-detect, per-host, or all
```

`universal/` is the source of truth. The `setups/` directories contain only the
front door: an install note, the host-specific command file, and Codex's optional
UI metadata. Nothing about the method is duplicated.

## Honest limits

- **No guarantee.** A broker can refuse, ignore, or re-add you. Suppression
  records help against re-scraping but are not universal.
- **Public professional data is not removable.** Your own site, LinkedIn,
  GitHub and press mentions are sources, not listings. The realistic goal is
  erasure of copies plus suppression.
- **Some work is yours.** CAPTCHAs, SMS codes, and identity-document checks are
  queued for you. The agent will not upload ID without a stated reason and your
  approval — and often the right answer is to refuse a blanket demand.
- **Email reveals a live address.** Sending from your mailbox confirms the
  address to the broker. That is the same trade every removal service makes.
- **Not everything is visible.** Records behind logins can only be found with
  an Article 15 access request. "Likely held" is a probability, not proof.
- **Credit files cannot be erased.** Accurate credit data is access and
  correction only. Company/director records are similar.
- **Complaints are not payouts.** A supervisory authority may take months and
  may not act. The skill does not promise fines, compensation, or deletion.
- **Not legal advice.** The agent is not a lawyer and does not provide legal
  advice. It cites rights and sends factual requests.
- **Never pay.** No removal site, reputation service, or cold caller should be
  paid. This campaign is free.

## Privacy and removal

- State lives in `~/.local/share/privacy-cleanup/`. Back it up only if you
  accept that it contains personal data.
- The skill files themselves never contain your name, address, phone, email,
  employer, or listing URLs.
- To uninstall:

  ```sh
  ./install.sh uninstall          # all hosts
  ./install.sh uninstall claude   # or opencode / codex
  ```

  Then delete `~/.local/share/privacy-cleanup/` if you no longer need the log.

## Portability

The workflow is agent-agnostic: web search plus browser automation is enough.
The Gmail prefill technique assumes a logged-in Gmail tab in the browser the
agent controls. With another provider, use its compose prefill or drafts. With
no browser or mail tool, the agent must say so and hand you ready-to-send
drafts — never claim a message was sent when it was only written.

## License

MIT. See [LICENSE](LICENSE).
