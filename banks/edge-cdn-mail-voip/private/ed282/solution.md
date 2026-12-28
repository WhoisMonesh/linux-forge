```bash
grep -n 'LEGACY_DRIFT_ED282' /etc/suricata/rules/exp.rules
sed -i 's|LEGACY_DRIFT_ED282|Probe exp|g' /etc/suricata/rules/exp.rules
cat /etc/suricata/rules/exp.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/exp.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
