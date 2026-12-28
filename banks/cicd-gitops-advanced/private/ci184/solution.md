```bash
grep -n 'LEGACY_DRIFT_CI184' /opt/gitops/flux/delta.yaml
sed -i 's|LEGACY_DRIFT_CI184|name: delta|g' /opt/gitops/flux/delta.yaml
cat /opt/gitops/flux/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/delta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
