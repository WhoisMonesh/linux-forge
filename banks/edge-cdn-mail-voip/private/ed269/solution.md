```bash
grep -n 'LEGACY_DRIFT_ED269' /etc/suricata/rules/ci.rules
sed -i 's|LEGACY_DRIFT_ED269|Probe ci|g' /etc/suricata/rules/ci.rules
cat /etc/suricata/rules/ci.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/ci.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
