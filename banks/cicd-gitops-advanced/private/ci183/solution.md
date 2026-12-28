```bash
grep -n 'LEGACY_DRIFT_CI183' /opt/gitops/flux/gamma.yaml
sed -i 's|LEGACY_DRIFT_CI183|name: gamma|g' /opt/gitops/flux/gamma.yaml
cat /opt/gitops/flux/gamma.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/gamma.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
