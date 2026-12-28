```bash
grep -n 'LEGACY_DRIFT_CI197' /opt/gitops/flux/cobalt.yaml
sed -i 's|LEGACY_DRIFT_CI197|name: cobalt|g' /opt/gitops/flux/cobalt.yaml
cat /opt/gitops/flux/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cobalt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
