```bash
grep -n 'LEGACY_DRIFT_C066' /opt/k8s/statefulset-postgres-ss.yaml
sed -i 's|LEGACY_DRIFT_C066|kind: StatefulSet|g' /opt/k8s/statefulset-postgres-ss.yaml
cat /opt/k8s/statefulset-postgres-ss.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/statefulset-postgres-ss.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
