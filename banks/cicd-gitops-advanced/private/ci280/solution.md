```bash
grep -n 'LEGACY_DRIFT_CI280' /opt/gitops/trivy/kite.yaml
sed -i 's|LEGACY_DRIFT_CI280|scan target: kite|g' /opt/gitops/trivy/kite.yaml
cat /opt/gitops/trivy/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/kite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
