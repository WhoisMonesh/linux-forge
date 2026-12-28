```bash
grep -n 'LEGACY_DRIFT_CI223' /opt/gitops/flux/legacy.yaml
sed -i 's|LEGACY_DRIFT_CI223|name: legacy|g' /opt/gitops/flux/legacy.yaml
cat /opt/gitops/flux/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/legacy.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
