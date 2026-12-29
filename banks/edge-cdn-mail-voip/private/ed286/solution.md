```bash
grep -n 'old_relay_target' /etc/suricata/rules/flag.rules
sed -i 's|old_relay_target|Probe flag|g' /etc/suricata/rules/flag.rules
cat /etc/suricata/rules/flag.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/flag.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
