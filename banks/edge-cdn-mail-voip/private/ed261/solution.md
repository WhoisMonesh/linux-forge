```bash
grep -n 'old_relay_target' /etc/suricata/rules/boot.rules
sed -i 's|old_relay_target|Probe boot|g' /etc/suricata/rules/boot.rules
cat /etc/suricata/rules/boot.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/boot.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
