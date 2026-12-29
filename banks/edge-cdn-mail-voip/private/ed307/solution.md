```bash
grep -n 'old_relay_target' /etc/suricata/rules/mail.rules
sed -i 's|old_relay_target|Probe mail|g' /etc/suricata/rules/mail.rules
cat /etc/suricata/rules/mail.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/mail.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
