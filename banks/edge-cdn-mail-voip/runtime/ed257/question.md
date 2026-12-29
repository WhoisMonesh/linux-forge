# [Change Request] Suricata Alert Rule: bak (suricata)

Production change ticket **CR-3132** requires bringing **`Suricata Alert Rule: bak (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/bak.rules`
- **Required state:** Must enforce **`Probe bak`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/bak.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
