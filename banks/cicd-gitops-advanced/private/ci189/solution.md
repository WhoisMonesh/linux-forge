```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/apex.yaml
sed -i 's|deprecated_ci_target|name: apex|g' /opt/gitops/flux/apex.yaml
cat /opt/gitops/flux/apex.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/apex.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
