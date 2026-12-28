```bash
grep -n 'LEGACY_DRIFT_ED287' /etc/suricata/rules/flow.rules
sed -i 's|LEGACY_DRIFT_ED287|Probe flow|g' /etc/suricata/rules/flow.rules
cat /etc/suricata/rules/flow.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/flow.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
