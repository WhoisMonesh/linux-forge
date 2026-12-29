# [Change Request] Suricata Alert Rule: cli (suricata)

Production change ticket **CR-7806** requires bringing **`Suricata Alert Rule: cli (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/cli.rules`
- **Required state:** Must enforce **`Probe cli`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/cli.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
