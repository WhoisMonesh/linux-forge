```bash
grep -n 'LEGACY_DRIFT_ED284' /etc/suricata/rules/file.rules
sed -i 's|LEGACY_DRIFT_ED284|Probe file|g' /etc/suricata/rules/file.rules
cat /etc/suricata/rules/file.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/file.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
