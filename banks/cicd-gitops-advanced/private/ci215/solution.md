```bash
grep -n 'LEGACY_DRIFT_CI215' /opt/gitops/flux/horizon.yaml
sed -i 's|LEGACY_DRIFT_CI215|name: horizon|g' /opt/gitops/flux/horizon.yaml
cat /opt/gitops/flux/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/horizon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
