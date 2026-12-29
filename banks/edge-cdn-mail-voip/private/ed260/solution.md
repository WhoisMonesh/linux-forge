```bash
grep -n 'old_relay_target' /etc/suricata/rules/blob.rules
sed -i 's|old_relay_target|Probe blob|g' /etc/suricata/rules/blob.rules
cat /etc/suricata/rules/blob.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/blob.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
