# [Change Request] Suricata Alert Rule: key (suricata)

Production change ticket **CR-3574** requires bringing **`Suricata Alert Rule: key (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/key.rules`
- **Required state:** Must enforce **`Probe key`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/key.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
