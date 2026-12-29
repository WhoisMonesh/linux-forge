# [Change Request] Suricata Alert Rule: flag (suricata)

Production change ticket **CR-6974** requires bringing **`Suricata Alert Rule: flag (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/flag.rules`
- **Required state:** Must enforce **`Probe flag`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/flag.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
