```bash
grep -n 'LEGACY_DRIFT_CI204' /opt/gitops/flux/ember.yaml
sed -i 's|LEGACY_DRIFT_CI204|name: ember|g' /opt/gitops/flux/ember.yaml
cat /opt/gitops/flux/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/ember.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
