```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/horizon.yaml
sed -i 's|deprecated_ci_target|name: horizon|g' /opt/gitops/flux/horizon.yaml
cat /opt/gitops/flux/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/horizon.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
