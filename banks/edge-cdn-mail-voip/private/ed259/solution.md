```bash
grep -n 'LEGACY_DRIFT_ED259' /etc/suricata/rules/bill.rules
sed -i 's|LEGACY_DRIFT_ED259|Probe bill|g' /etc/suricata/rules/bill.rules
cat /etc/suricata/rules/bill.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/bill.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
