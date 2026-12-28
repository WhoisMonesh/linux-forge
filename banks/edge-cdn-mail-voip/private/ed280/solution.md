```bash
grep -n 'LEGACY_DRIFT_ED280' /etc/suricata/rules/etl.rules
sed -i 's|LEGACY_DRIFT_ED280|Probe etl|g' /etc/suricata/rules/etl.rules
cat /etc/suricata/rules/etl.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/etl.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
