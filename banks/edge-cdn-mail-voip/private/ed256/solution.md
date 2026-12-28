```bash
grep -n 'LEGACY_DRIFT_ED256' /etc/suricata/rules/auto.rules
sed -i 's|LEGACY_DRIFT_ED256|Probe auto|g' /etc/suricata/rules/auto.rules
cat /etc/suricata/rules/auto.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/auto.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
