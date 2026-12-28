```bash
grep -n 'LEGACY_DRIFT_CI290' /opt/gitops/trivy/meteor.yaml
sed -i 's|LEGACY_DRIFT_CI290|scan target: meteor|g' /opt/gitops/trivy/meteor.yaml
cat /opt/gitops/trivy/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/meteor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
