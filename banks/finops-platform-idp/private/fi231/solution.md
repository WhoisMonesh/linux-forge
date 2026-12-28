```bash
grep -n 'LEGACY_DRIFT_FI231' /opt/idp/karpenter/grpc.yaml
sed -i 's|LEGACY_DRIFT_FI231|name: pool-grpc|g' /opt/idp/karpenter/grpc.yaml
cat /opt/idp/karpenter/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
