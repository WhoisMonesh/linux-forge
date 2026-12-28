```bash
grep -n 'LEGACY_DRIFT_ED266' /etc/suricata/rules/cdn.rules
sed -i 's|LEGACY_DRIFT_ED266|Probe cdn|g' /etc/suricata/rules/cdn.rules
cat /etc/suricata/rules/cdn.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cdn.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
