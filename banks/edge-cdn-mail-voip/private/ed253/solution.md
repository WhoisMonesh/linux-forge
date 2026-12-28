```bash
grep -n 'LEGACY_DRIFT_ED253' /etc/suricata/rules/app.rules
sed -i 's|LEGACY_DRIFT_ED253|Probe app|g' /etc/suricata/rules/app.rules
cat /etc/suricata/rules/app.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/app.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
