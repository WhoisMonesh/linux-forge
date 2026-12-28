```bash
grep -n 'LEGACY_DRIFT_CI194' /opt/gitops/flux/cedar.yaml
sed -i 's|LEGACY_DRIFT_CI194|name: cedar|g' /opt/gitops/flux/cedar.yaml
cat /opt/gitops/flux/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cedar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
