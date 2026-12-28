```bash
grep -n 'LEGACY_DRIFT_SE107' /opt/devsec/kyverno/grpc.yaml
sed -i 's|LEGACY_DRIFT_SE107|name: enforce-grpc|g' /opt/devsec/kyverno/grpc.yaml
cat /opt/devsec/kyverno/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
