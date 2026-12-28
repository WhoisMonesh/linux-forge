```bash
grep -n 'LEGACY_DRIFT_C053' /opt/k8s/deployment-catalog.yaml
sed -i 's|LEGACY_DRIFT_C053|kind: Deployment|g' /opt/k8s/deployment-catalog.yaml
cat /opt/k8s/deployment-catalog.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/deployment-catalog.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
