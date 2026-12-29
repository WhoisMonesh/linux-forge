```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/origin.yaml
sed -i 's|deprecated_ci_target|name: origin|g' /opt/gitops/flux/origin.yaml
cat /opt/gitops/flux/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/origin.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
