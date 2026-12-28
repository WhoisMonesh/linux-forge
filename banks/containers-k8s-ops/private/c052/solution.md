```bash
grep -n 'LEGACY_DRIFT_C052' /opt/k8s/deployment-orders.yaml
sed -i 's|LEGACY_DRIFT_C052|kind: Deployment|g' /opt/k8s/deployment-orders.yaml
cat /opt/k8s/deployment-orders.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/deployment-orders.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
