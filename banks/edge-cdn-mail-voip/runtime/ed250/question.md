# [Change Request] Suricata Alert Rule: adm (suricata)

Production change ticket **CR-2707** requires bringing **`Suricata Alert Rule: adm (suricata)`** back into baseline compliance.

- **Target config:** `/etc/suricata/rules/adm.rules`
- **Required state:** Must enforce **`Probe adm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/suricata/rules/adm.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
