```bash
grep -n 'LEGACY_DRIFT_ED299' /etc/suricata/rules/idx.rules
sed -i 's|LEGACY_DRIFT_ED299|Probe idx|g' /etc/suricata/rules/idx.rules
cat /etc/suricata/rules/idx.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/idx.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
