```bash
grep -n 'LEGACY_DRIFT_ED290' /etc/suricata/rules/geo.rules
sed -i 's|LEGACY_DRIFT_ED290|Probe geo|g' /etc/suricata/rules/geo.rules
cat /etc/suricata/rules/geo.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/geo.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
