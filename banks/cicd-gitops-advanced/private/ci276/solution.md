```bash
grep -n 'LEGACY_DRIFT_CI276' /opt/gitops/trivy/iron.yaml
sed -i 's|LEGACY_DRIFT_CI276|scan target: iron|g' /opt/gitops/trivy/iron.yaml
cat /opt/gitops/trivy/iron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/iron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
