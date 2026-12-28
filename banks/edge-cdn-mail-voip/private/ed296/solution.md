```bash
grep -n 'LEGACY_DRIFT_ED296' /etc/suricata/rules/hook.rules
sed -i 's|LEGACY_DRIFT_ED296|Probe hook|g' /etc/suricata/rules/hook.rules
cat /etc/suricata/rules/hook.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/hook.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
