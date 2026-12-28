```bash
grep -n 'LEGACY_DRIFT_ED254' /etc/suricata/rules/arch.rules
sed -i 's|LEGACY_DRIFT_ED254|Probe arch|g' /etc/suricata/rules/arch.rules
cat /etc/suricata/rules/arch.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/arch.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
