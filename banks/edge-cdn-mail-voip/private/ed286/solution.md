```bash
grep -n 'LEGACY_DRIFT_ED286' /etc/suricata/rules/flag.rules
sed -i 's|LEGACY_DRIFT_ED286|Probe flag|g' /etc/suricata/rules/flag.rules
cat /etc/suricata/rules/flag.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/flag.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
