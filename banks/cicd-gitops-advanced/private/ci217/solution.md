```bash
grep -n 'LEGACY_DRIFT_CI217' /opt/gitops/flux/jade.yaml
sed -i 's|LEGACY_DRIFT_CI217|name: jade|g' /opt/gitops/flux/jade.yaml
cat /opt/gitops/flux/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/jade.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
