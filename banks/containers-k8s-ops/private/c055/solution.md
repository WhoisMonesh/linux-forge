```bash
grep -n 'LEGACY_DRIFT_C055' /opt/k8s/deployment-search.yaml
sed -i 's|LEGACY_DRIFT_C055|kind: Deployment|g' /opt/k8s/deployment-search.yaml
cat /opt/k8s/deployment-search.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/deployment-search.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
