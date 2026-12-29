```bash
grep -n 'old_relay_target' /etc/suricata/rules/grpc.rules
sed -i 's|old_relay_target|Probe grpc|g' /etc/suricata/rules/grpc.rules
cat /etc/suricata/rules/grpc.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/grpc.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
