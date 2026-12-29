```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/delta.yaml
sed -i 's|deprecated_ci_target|name: delta|g' /opt/gitops/flux/delta.yaml
cat /opt/gitops/flux/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/delta.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
