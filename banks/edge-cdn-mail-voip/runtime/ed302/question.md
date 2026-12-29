# [Change Request] Suricata Alert Rule: inv (suricata)

Production change ticket **CR-2122** requires bringing **`Suricata Alert Rule: inv (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/inv.rules`
- **Required state:** Must enforce **`Probe inv`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/inv.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
