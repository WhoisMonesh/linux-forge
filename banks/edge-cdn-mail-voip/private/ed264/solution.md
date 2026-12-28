```bash
grep -n 'LEGACY_DRIFT_ED264' /etc/suricata/rules/calc.rules
sed -i 's|LEGACY_DRIFT_ED264|Probe calc|g' /etc/suricata/rules/calc.rules
cat /etc/suricata/rules/calc.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/calc.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
