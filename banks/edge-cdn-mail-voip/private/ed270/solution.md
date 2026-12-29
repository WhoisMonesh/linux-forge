```bash
grep -n 'old_relay_target' /etc/suricata/rules/cli.rules
sed -i 's|old_relay_target|Probe cli|g' /etc/suricata/rules/cli.rules
cat /etc/suricata/rules/cli.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cli.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
