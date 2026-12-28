```bash
grep -n 'LEGACY_DRIFT_ED293' /etc/suricata/rules/grpc.rules
sed -i 's|LEGACY_DRIFT_ED293|Probe grpc|g' /etc/suricata/rules/grpc.rules
cat /etc/suricata/rules/grpc.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/grpc.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
