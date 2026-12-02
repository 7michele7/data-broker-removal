# GDPR request template

Copy the letter, replace every `{{placeholder}}`, and delete any optional block
that does not apply. Never leave a placeholder visible in an outgoing message.
Keep the user's real values only in the local state directory, never here.

Fill from `identity.json`:

- `{{full_name}}` — legal name as the user wants it used.
- `{{address_block}}` — one line per address, most recent first.
- `{{email}}` — the address the request is sent from.
- `{{phone_block}}` — one phone per line, or delete the block.
- `{{birth_year}}` — year only; no full date of birth.
- `{{broker_name}}` — the controller's legal name.
- `{{record_url}}` — the public listing, or "your database" if not public.
- `{{record_description}}` — what the record shows, factually.
- `{{authority}}` — CNPD, Garante, AEPD, or IDPC.
- `{{authority_full}}` — full name of that authority.
- `{{collision_note}}` — optional same-name warning.

Subject:

```
GDPR rights request — access, erasure and objection — {{full_name}}
```

---

Dear Data Protection Officer,

I am exercising my rights under Regulation (EU) 2016/679 ("GDPR"), and under
the national data-protection law of my country of residence where applicable.

**Identity of the data subject**

```
Name:    {{full_name}}
Born:    {{birth_year}}
Address: {{address_block}}
Email:   {{email}}
Phone:   {{phone_block}}
```

I believe you process personal data about me in your database, in a record that
identifies me as {{record_description}}. I have seen a record matching this
description at {{record_url}}.

{{collision_note}}

I therefore request, under the GDPR:

1. **Article 15 — access.** Confirmation of whether you process personal data
   about me, and if so a copy of it, together with the purposes of processing,
   the categories of data, the recipients or categories of recipients, the
   source of the data, and the retention period or the criteria used to set it.

2. **Article 17 — erasure.** Erasure of that personal data without undue delay.

3. **Article 21 — objection.** Objection to any processing of my personal data
   for direct marketing, and to processing based on legitimate interests,
   including any profiling connected with it. Please stop that processing.

4. **Article 7(3) — withdrawal of consent.** Withdrawal of any consent you may
   rely on for this processing.

5. **Article 16 — rectification.** Correction of any inaccuracy in the record,
   including a location, employer, role, or contact detail that is not current.

Please also tell me what minimal suppression record you intend to keep after
erasure, and what it prevents, so that the profile is not recreated from the
same public sources at your next refresh. If you keep such a record, state its
fields and its retention period.

If you are not the controller for this record, please tell me who is.

I understand you may need to verify my identity. Please tell me what is
strictly necessary for that purpose, why it is necessary, how it will be used,
and how long it will be kept. Do not ask for more than is required. I will not
send identity documents unless you explain why they are needed and what you
will do with them; a blanket demand for a passport or identity card is not a
proportionate response to a request made from the address already associated
with the record.

Please respond within one month of receiving this message, as required by
Article 12(3). If you refuse any part of this request, please give your reasons
and inform me of my right to lodge a complaint with the {{authority_full}}
({{authority}}) and, where relevant, with the supervisory authority of any
other country in which I have lived.

I am sending this from the email address above and can confirm receipt of your
reply there.

Yours sincerely,

{{full_name}}

---

## Optional inserts

**Same-name collision.** Use when inventory found another person with the same
name. Never ask the broker to delete that person's record.

```
Please note that there is a different individual with the same name, who works
at {{other_employer}} in {{other_city}}. That person is not me and must not be
affected by this request. My record is the one associated with {{user_employer}}
in {{user_city}}, and with the email address above.
```

**Professional / B2B database.** Use for tier B and C.

```
I understand that this record may have been compiled from public professional
sources such as my employer's website, professional networks, or conference
listings. That does not remove your obligations as controller: you must still
identify your lawful basis, honour my objection, and erase the data where no
overriding basis applies.
```

**Consumer marketing compiler.** Use for tier D.

```
If you sell, license, or otherwise disclose this data to third parties, please
identify the categories of recipients and confirm that you have instructed them
to give effect to this erasure and objection.
```

**Ad-tech / identifier-based.** Use for tier E only when the user has a cookie,
device, or hashed-identifier route.

```
I object to processing based on legitimate interests for advertising,
measurement, and profiling. Where you match records using a cookie, device
identifier, or hashed email, apply this objection to those identifiers as well
as to my name.
```

**Credit file.** Use for tier G. Access and correction only.

```
This is a request for access under Article 15 and for rectification under
Article 16. I am not asking you to erase accurate credit information; I am
asking you to confirm what you hold, correct anything inaccurate, and stop any
use for marketing.
```

**Public authority or employer.** Do not send. This campaign does not contact
employers, HR, banks, governments, or the user's own accounts.

---

## Complaint skeleton

Use only after the three escalation conditions are met: proof of delivery,
30 days elapsed, no substantive reply.

```
To: {{authority}}
Subject: Complaint under Article 77 GDPR — {{broker_name}} — {{full_name}}

I am {{full_name}}, resident in {{country}}. On {{sent_date}} I sent
{{broker_name}} a request under Articles 15, 17, 21, 16 and 7(3) GDPR,
delivered to {{broker_email}}. Proof of sending is attached.

The 30-day period under Article 12(3) expired on {{deadline}}. As of today I
have received no substantive response / received a refusal dated {{date}}.

I ask the authority to:
1. assess the controller's compliance with Articles 12, 15, 16, 17 and 21;
2. order the controller to respond and to erase or suppress the data;
3. take any other measure the authority considers appropriate.

Attachments: the original request, delivery proof, and any reply.

{{full_name}}
{{address_block}}
{{email}}
```

Do not add legal argument beyond the articles cited. Do not threaten litigation,
claim damages, or promise a result. State facts and ask for the remedy.
