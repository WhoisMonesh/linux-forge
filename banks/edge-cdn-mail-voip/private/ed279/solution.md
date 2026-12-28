```bash
grep -n 'LEGACY_DRIFT_ED279' /etc/suricata/rules/edge.rules
sed -i 's|LEGACY_DRIFT_ED279|Probe edge|g' /etc/suricata/rules/edge.rules
cat /etc/suricata/rules/edge.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/edge.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
