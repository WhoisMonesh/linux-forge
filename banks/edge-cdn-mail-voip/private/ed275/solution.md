```bash
grep -n 'LEGACY_DRIFT_ED275' /etc/suricata/rules/data.rules
sed -i 's|LEGACY_DRIFT_ED275|Probe data|g' /etc/suricata/rules/data.rules
cat /etc/suricata/rules/data.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/data.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
