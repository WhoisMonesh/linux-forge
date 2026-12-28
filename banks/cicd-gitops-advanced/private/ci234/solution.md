```bash
grep -n 'LEGACY_DRIFT_CI234' /opt/gitops/flux/nova.yaml
sed -i 's|LEGACY_DRIFT_CI234|name: nova|g' /opt/gitops/flux/nova.yaml
cat /opt/gitops/flux/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nova.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
