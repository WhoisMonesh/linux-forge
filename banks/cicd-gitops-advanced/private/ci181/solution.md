```bash
grep -n 'LEGACY_DRIFT_CI181' /opt/gitops/flux/alpha.yaml
sed -i 's|LEGACY_DRIFT_CI181|name: alpha|g' /opt/gitops/flux/alpha.yaml
cat /opt/gitops/flux/alpha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/alpha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
