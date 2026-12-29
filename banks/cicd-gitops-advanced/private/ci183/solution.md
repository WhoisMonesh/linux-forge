```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/gamma.yaml
sed -i 's|deprecated_ci_target|name: gamma|g' /opt/gitops/flux/gamma.yaml
cat /opt/gitops/flux/gamma.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/gamma.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
