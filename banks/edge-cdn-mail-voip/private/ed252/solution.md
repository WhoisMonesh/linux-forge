```bash
grep -n 'LEGACY_DRIFT_ED252' /etc/suricata/rules/api.rules
sed -i 's|LEGACY_DRIFT_ED252|Probe api|g' /etc/suricata/rules/api.rules
cat /etc/suricata/rules/api.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/api.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
