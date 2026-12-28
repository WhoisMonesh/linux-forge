```bash
grep -n 'LEGACY_DRIFT_ED301' /etc/suricata/rules/ing.rules
sed -i 's|LEGACY_DRIFT_ED301|Probe ing|g' /etc/suricata/rules/ing.rules
cat /etc/suricata/rules/ing.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/ing.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
