```bash
grep -n 'LEGACY_DRIFT_ED273' /etc/suricata/rules/crm.rules
sed -i 's|LEGACY_DRIFT_ED273|Probe crm|g' /etc/suricata/rules/crm.rules
cat /etc/suricata/rules/crm.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/crm.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
