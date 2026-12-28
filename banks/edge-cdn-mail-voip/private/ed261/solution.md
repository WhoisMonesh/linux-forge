```bash
grep -n 'LEGACY_DRIFT_ED261' /etc/suricata/rules/boot.rules
sed -i 's|LEGACY_DRIFT_ED261|Probe boot|g' /etc/suricata/rules/boot.rules
cat /etc/suricata/rules/boot.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/boot.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
