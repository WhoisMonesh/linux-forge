```bash
grep -n 'LEGACY_DRIFT_ED272' /etc/suricata/rules/core.rules
sed -i 's|LEGACY_DRIFT_ED272|Probe core|g' /etc/suricata/rules/core.rules
cat /etc/suricata/rules/core.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/core.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
