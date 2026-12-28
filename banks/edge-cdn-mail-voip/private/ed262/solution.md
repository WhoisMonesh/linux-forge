```bash
grep -n 'LEGACY_DRIFT_ED262' /etc/suricata/rules/bus.rules
sed -i 's|LEGACY_DRIFT_ED262|Probe bus|g' /etc/suricata/rules/bus.rules
cat /etc/suricata/rules/bus.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/bus.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
