```bash
grep -n 'LEGACY_DRIFT_ED294' /etc/suricata/rules/gw.rules
sed -i 's|LEGACY_DRIFT_ED294|Probe gw|g' /etc/suricata/rules/gw.rules
cat /etc/suricata/rules/gw.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/gw.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
