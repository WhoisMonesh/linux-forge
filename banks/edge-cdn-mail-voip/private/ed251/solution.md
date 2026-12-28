```bash
grep -n 'LEGACY_DRIFT_ED251' /etc/suricata/rules/alert.rules
sed -i 's|LEGACY_DRIFT_ED251|Probe alert|g' /etc/suricata/rules/alert.rules
cat /etc/suricata/rules/alert.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/alert.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
