```bash
grep -n 'LEGACY_DRIFT_ED309' /etc/suricata/rules/mesh.rules
sed -i 's|LEGACY_DRIFT_ED309|Probe mesh|g' /etc/suricata/rules/mesh.rules
cat /etc/suricata/rules/mesh.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/mesh.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
