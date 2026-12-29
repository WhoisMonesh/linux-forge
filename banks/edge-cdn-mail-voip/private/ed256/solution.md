```bash
grep -n 'old_relay_target' /etc/suricata/rules/auto.rules
sed -i 's|old_relay_target|Probe auto|g' /etc/suricata/rules/auto.rules
cat /etc/suricata/rules/auto.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/auto.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
