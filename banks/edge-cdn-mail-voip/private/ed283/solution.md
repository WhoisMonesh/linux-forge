```bash
grep -n 'LEGACY_DRIFT_ED283' /etc/suricata/rules/fed.rules
sed -i 's|LEGACY_DRIFT_ED283|Probe fed|g' /etc/suricata/rules/fed.rules
cat /etc/suricata/rules/fed.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/fed.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
