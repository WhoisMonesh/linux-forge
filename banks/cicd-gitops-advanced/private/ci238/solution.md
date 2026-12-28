```bash
grep -n 'LEGACY_DRIFT_CI238' /opt/gitops/flux/origin.yaml
sed -i 's|LEGACY_DRIFT_CI238|name: origin|g' /opt/gitops/flux/origin.yaml
cat /opt/gitops/flux/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/origin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
