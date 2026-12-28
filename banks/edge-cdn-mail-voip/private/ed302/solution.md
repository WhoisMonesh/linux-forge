```bash
grep -n 'LEGACY_DRIFT_ED302' /etc/suricata/rules/inv.rules
sed -i 's|LEGACY_DRIFT_ED302|Probe inv|g' /etc/suricata/rules/inv.rules
cat /etc/suricata/rules/inv.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/inv.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
