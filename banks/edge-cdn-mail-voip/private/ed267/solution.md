```bash
grep -n 'LEGACY_DRIFT_ED267' /etc/suricata/rules/cert.rules
sed -i 's|LEGACY_DRIFT_ED267|Probe cert|g' /etc/suricata/rules/cert.rules
cat /etc/suricata/rules/cert.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cert.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
