```bash
grep -n 'LEGACY_DRIFT_IA293' /etc/pam.d/custom-grpc
sed -i 's|LEGACY_DRIFT_IA293|service: grpc|g' /etc/pam.d/custom-grpc
cat /etc/pam.d/custom-grpc
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-grpc` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
