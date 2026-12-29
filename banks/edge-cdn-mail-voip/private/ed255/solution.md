```bash
grep -n 'old_relay_target' /etc/suricata/rules/auth.rules
sed -i 's|old_relay_target|Probe auth|g' /etc/suricata/rules/auth.rules
cat /etc/suricata/rules/auth.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/auth.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
