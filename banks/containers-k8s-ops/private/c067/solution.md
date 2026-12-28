```bash
grep -n 'LEGACY_DRIFT_C067' /opt/k8s/statefulset-redis-ss.yaml
sed -i 's|LEGACY_DRIFT_C067|kind: StatefulSet|g' /opt/k8s/statefulset-redis-ss.yaml
cat /opt/k8s/statefulset-redis-ss.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/statefulset-redis-ss.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
