```bash
grep -n 'LEGACY_DRIFT_ED307' /etc/suricata/rules/mail.rules
sed -i 's|LEGACY_DRIFT_ED307|Probe mail|g' /etc/suricata/rules/mail.rules
cat /etc/suricata/rules/mail.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/mail.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
