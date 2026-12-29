```bash
grep -n 'old_relay_target' /etc/suricata/rules/map.rules
sed -i 's|old_relay_target|Probe map|g' /etc/suricata/rules/map.rules
cat /etc/suricata/rules/map.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/map.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
