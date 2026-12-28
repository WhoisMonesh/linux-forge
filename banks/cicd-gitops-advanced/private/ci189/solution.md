```bash
grep -n 'LEGACY_DRIFT_CI189' /opt/gitops/flux/apex.yaml
sed -i 's|LEGACY_DRIFT_CI189|name: apex|g' /opt/gitops/flux/apex.yaml
cat /opt/gitops/flux/apex.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/apex.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
