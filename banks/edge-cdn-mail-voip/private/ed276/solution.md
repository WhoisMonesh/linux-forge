```bash
grep -n 'LEGACY_DRIFT_ED276' /etc/suricata/rules/db.rules
sed -i 's|LEGACY_DRIFT_ED276|Probe db|g' /etc/suricata/rules/db.rules
cat /etc/suricata/rules/db.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/db.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
