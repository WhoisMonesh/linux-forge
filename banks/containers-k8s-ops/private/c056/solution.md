```bash
grep -n 'LEGACY_DRIFT_C056' /opt/k8s/deployment-gateway.yaml
sed -i 's|LEGACY_DRIFT_C056|kind: Deployment|g' /opt/k8s/deployment-gateway.yaml
cat /opt/k8s/deployment-gateway.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/deployment-gateway.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
