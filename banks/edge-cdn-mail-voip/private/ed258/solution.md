```bash
grep -n 'LEGACY_DRIFT_ED258' /etc/suricata/rules/batch.rules
sed -i 's|LEGACY_DRIFT_ED258|Probe batch|g' /etc/suricata/rules/batch.rules
cat /etc/suricata/rules/batch.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/batch.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
