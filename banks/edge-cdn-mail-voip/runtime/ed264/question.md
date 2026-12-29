# [Change Request] Suricata Alert Rule: calc (suricata)

Production change ticket **CR-8788** requires bringing **`Suricata Alert Rule: calc (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/calc.rules`
- **Required state:** Must enforce **`Probe calc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/calc.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
