```bash
grep -n 'old_relay_target' /etc/suricata/rules/git.rules
sed -i 's|old_relay_target|Probe git|g' /etc/suricata/rules/git.rules
cat /etc/suricata/rules/git.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/git.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
