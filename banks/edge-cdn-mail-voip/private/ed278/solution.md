```bash
grep -n 'LEGACY_DRIFT_ED278' /etc/suricata/rules/docs.rules
sed -i 's|LEGACY_DRIFT_ED278|Probe docs|g' /etc/suricata/rules/docs.rules
cat /etc/suricata/rules/docs.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/docs.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
