```bash
grep -n 'LEGACY_DRIFT_ED304' /etc/suricata/rules/key.rules
sed -i 's|LEGACY_DRIFT_ED304|Probe key|g' /etc/suricata/rules/key.rules
cat /etc/suricata/rules/key.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/key.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
