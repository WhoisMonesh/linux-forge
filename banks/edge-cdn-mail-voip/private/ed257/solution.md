```bash
grep -n 'LEGACY_DRIFT_ED257' /etc/suricata/rules/bak.rules
sed -i 's|LEGACY_DRIFT_ED257|Probe bak|g' /etc/suricata/rules/bak.rules
cat /etc/suricata/rules/bak.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/bak.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
