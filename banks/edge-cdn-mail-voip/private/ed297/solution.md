```bash
grep -n 'LEGACY_DRIFT_ED297' /etc/suricata/rules/hr.rules
sed -i 's|LEGACY_DRIFT_ED297|Probe hr|g' /etc/suricata/rules/hr.rules
cat /etc/suricata/rules/hr.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/hr.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
