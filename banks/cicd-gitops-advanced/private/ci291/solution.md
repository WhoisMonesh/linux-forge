```bash
grep -n 'LEGACY_DRIFT_CI291' /opt/gitops/trivy/nexus.yaml
sed -i 's|LEGACY_DRIFT_CI291|scan target: nexus|g' /opt/gitops/trivy/nexus.yaml
cat /opt/gitops/trivy/nexus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/nexus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
