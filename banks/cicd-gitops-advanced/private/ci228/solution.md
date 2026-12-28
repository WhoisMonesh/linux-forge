```bash
grep -n 'LEGACY_DRIFT_CI228' /opt/gitops/flux/mercury.yaml
sed -i 's|LEGACY_DRIFT_CI228|name: mercury|g' /opt/gitops/flux/mercury.yaml
cat /opt/gitops/flux/mercury.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/mercury.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
