```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/carbon.yaml
sed -i 's|deprecated_ci_target|name: carbon|g' /opt/gitops/flux/carbon.yaml
cat /opt/gitops/flux/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/carbon.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
