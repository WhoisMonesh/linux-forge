```bash
grep -n 'LEGACY_DRIFT_RH293' /etc/udev/rules.d/99-grpc.rules
sed -i 's|LEGACY_DRIFT_RH293|ID_SERIAL}=="grpc"|g' /etc/udev/rules.d/99-grpc.rules
cat /etc/udev/rules.d/99-grpc.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-grpc.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
