```bash
grep -n 'LEGACY_DRIFT_ED270' /etc/suricata/rules/cli.rules
sed -i 's|LEGACY_DRIFT_ED270|Probe cli|g' /etc/suricata/rules/cli.rules
cat /etc/suricata/rules/cli.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cli.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
