```bash
grep -n 'LEGACY_DRIFT_ED295' /etc/suricata/rules/ha.rules
sed -i 's|LEGACY_DRIFT_ED295|Probe ha|g' /etc/suricata/rules/ha.rules
cat /etc/suricata/rules/ha.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/ha.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
