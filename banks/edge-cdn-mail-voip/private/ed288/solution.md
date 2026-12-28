```bash
grep -n 'LEGACY_DRIFT_ED288' /etc/suricata/rules/form.rules
sed -i 's|LEGACY_DRIFT_ED288|Probe form|g' /etc/suricata/rules/form.rules
cat /etc/suricata/rules/form.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/form.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
