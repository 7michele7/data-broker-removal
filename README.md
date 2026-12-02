# Data Broker Removal

A skill for OpenCode, Claude Code and Codex that runs a GDPR data-broker removal
campaign for one person. It asks for your details, shows you a table of what the
web holds about you, emails the brokers, tracks the 30-day deadlines, and
complains to the regulator if they ignore you.

It runs from your own mailbox, for free. Everything it learns stays on your
machine.

## Requirements

- OpenCode, Claude Code or Codex. Other agents that load a `SKILL.md` and can
  search the web should also work.
- A browser the agent can drive, with a logged-in Gmail tab, if you want it to
  send. Without that it writes the letters and queues them for you to send
  yourself.
- 30 to 60 minutes for the questions and research, then a few minutes a week.

## Install

```sh
git clone https://github.com/7michele7/data-broker-removal.git
cd data-broker-removal
./install.sh
```

With no argument, the installer sets up whichever hosts it finds. To choose:

| Host | Install | You type |
|---|---|---|
| OpenCode | `./install.sh opencode` | `/privacy-cleanup` |
| Claude Code | `./install.sh claude` | `/privacy-cleanup` or `/data-broker-removal` |
| Codex | `./install.sh codex` | `$data-broker-removal` |
| All three | `./install.sh all` | |

Plain language works too: "remove my data from data brokers", "GDPR erasure
request", "delete my personal data online".

Setup notes with manual copy commands and project-local installs:
[OpenCode](setups/opencode/README.md), [Claude Code](setups/claude/README.md),
[Codex](setups/codex/README.md).

## What it does

1. **Asks.** One message with every question: name variants, addresses for the
   last ten years, phone numbers, emails, countries and years, birth year,
   personal or business scope, which mailbox to send from, how much detail to
   include, and whether to file complaints automatically.
2. **Shows you the table.** Searches your name, each phone number and each
   email, then checks the broker portals. Every result goes into one table:
   source, link, what it displays, which identifiers match you, and confidence.
   Same-name collisions get their own row so they are never deleted by mistake.
   Broker portals that came back clean are listed too. Nothing is sent until you
   approve the rows.
3. **Sorts.** Writes `identity.json`, `brokers.json` and `send-log.json` under
   `~/.local/share/privacy-cleanup/`, all mode `0600`, and ranks brokers from
   confirmed listings down to credit files.
4. **Sends.** Email first. It fills Gmail's compose window, checks the
   recipient, subject and body, clicks Send, and waits for Gmail's "Message
   sent" confirmation. Sends are paced and logged. Each letter names the record
   it is about, with a warning where someone with your name is a different
   person.
5. **Cites the law.** GDPR Articles 15, 17, 21, 16 and 7(3), the specific
   record, a question about what suppression record the broker will keep, a
   limit on identity checks, and a 30-day deadline under Article 12(3).
6. **Follows up.** Tracks every deadline. At day 30 it files a complaint with
   the right authority, but only if you asked for that, only with proof the
   email arrived, and only when there was no real reply. You get a copy.
7. **Reports.** The same exposure table with a status column, plus what was
   sent, what is waiting on you, what is probably held but unproven, and what it
   could not do.

## Limits

- **No guarantee.** A broker can refuse, ignore you, or add you back. A
  suppression record helps, but it is not permanent.
- **Public professional data stays.** Your site, LinkedIn, GitHub and press
  mentions are sources, not listings. The realistic goal is deleting copies and
  stopping re-scraping.
- **Some steps are yours.** CAPTCHAs, SMS codes and ID checks are queued for
  you. The agent will not upload a document without a stated reason and your
  approval, and often the right answer is to refuse.
- **Email confirms your address.** Sending from your mailbox tells the broker
  that the address is live. Every removal service makes the same trade.
- **Some records are invisible.** Anything behind a login can only be found
  with an Article 15 access request. "Likely held" is a probability, not proof.
- **Credit files cannot be erased.** Accurate credit data is access and
  correction only. Company and director records are similar.
- **A complaint is not a payout.** Regulators can take months and may do
  nothing. No fines, compensation or deletion are promised.
- **Not legal advice.** The agent is not a lawyer. It cites rights and sends
  factual requests.
- **Never pay.** No removal site, reputation service or cold caller should be
  paid for this.

## Your data

- Campaign files live in `~/.local/share/privacy-cleanup/`. Back them up only if
  you accept that they contain personal data.
- The skill files contain no personal data.
- Uninstall:

  ```sh
  ./install.sh uninstall          # all hosts
  ./install.sh uninstall claude   # or opencode / codex
  ```

  Delete `~/.local/share/privacy-cleanup/` separately if you no longer want the
  log.

## Repository layout

```
universal/     the skill and its references, identical on every host
setups/        install notes, command files, Codex metadata
install.sh     install, auto-detect or uninstall
```

## Portability

The workflow only needs web search and a browser. The Gmail technique assumes a
logged-in Gmail tab in the browser the agent controls; another provider means
its own compose window or drafts. Without browser automation the agent produces
drafts and a queue, and must not claim anything was sent.

## License

MIT. See [LICENSE](LICENSE).
