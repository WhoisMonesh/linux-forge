```bash
grep -n 'LEGACY_DRIFT_ED308' /etc/suricata/rules/map.rules
sed -i 's|LEGACY_DRIFT_ED308|Probe map|g' /etc/suricata/rules/map.rules
cat /etc/suricata/rules/map.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/map.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
