```bash
grep -n 'LEGACY_DRIFT_C076' /opt/k8s/role-pod-reader.yaml
sed -i 's|LEGACY_DRIFT_C076|kind: Role|g' /opt/k8s/role-pod-reader.yaml
cat /opt/k8s/role-pod-reader.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/role-pod-reader.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
