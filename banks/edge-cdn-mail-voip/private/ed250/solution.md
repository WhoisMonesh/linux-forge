```bash
grep -n 'LEGACY_DRIFT_ED250' /etc/suricata/rules/adm.rules
sed -i 's|LEGACY_DRIFT_ED250|Probe adm|g' /etc/suricata/rules/adm.rules
cat /etc/suricata/rules/adm.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/adm.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
