```bash
grep -n 'LEGACY_DRIFT_ED306' /etc/suricata/rules/log.rules
sed -i 's|LEGACY_DRIFT_ED306|Probe log|g' /etc/suricata/rules/log.rules
cat /etc/suricata/rules/log.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/log.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
