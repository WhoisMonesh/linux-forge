# [Change Request] Suricata Alert Rule: bus (suricata)

Production change ticket **CR-9441** requires bringing **`Suricata Alert Rule: bus (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/bus.rules`
- **Required state:** Must enforce **`Probe bus`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/bus.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
