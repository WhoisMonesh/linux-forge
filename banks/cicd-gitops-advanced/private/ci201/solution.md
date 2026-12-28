```bash
grep -n 'LEGACY_DRIFT_CI201' /opt/gitops/flux/drift.yaml
sed -i 's|LEGACY_DRIFT_CI201|name: drift|g' /opt/gitops/flux/drift.yaml
cat /opt/gitops/flux/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/drift.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
