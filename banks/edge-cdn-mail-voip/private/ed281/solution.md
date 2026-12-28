```bash
grep -n 'LEGACY_DRIFT_ED281' /etc/suricata/rules/evt.rules
sed -i 's|LEGACY_DRIFT_ED281|Probe evt|g' /etc/suricata/rules/evt.rules
cat /etc/suricata/rules/evt.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/evt.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
