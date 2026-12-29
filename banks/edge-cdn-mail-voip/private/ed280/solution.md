```bash
grep -n 'old_relay_target' /etc/suricata/rules/etl.rules
sed -i 's|old_relay_target|Probe etl|g' /etc/suricata/rules/etl.rules
cat /etc/suricata/rules/etl.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/etl.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
