```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/granite.yaml
sed -i 's|deprecated_ci_target|name: granite|g' /opt/gitops/flux/granite.yaml
cat /opt/gitops/flux/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/granite.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
