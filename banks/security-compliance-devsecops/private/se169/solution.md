```bash
grep -n 'LEGACY_DRIFT_SE169' /etc/falco/rules.d/grpc.yaml
sed -i 's|LEGACY_DRIFT_SE169|Detect grpc Shell|g' /etc/falco/rules.d/grpc.yaml
cat /etc/falco/rules.d/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
