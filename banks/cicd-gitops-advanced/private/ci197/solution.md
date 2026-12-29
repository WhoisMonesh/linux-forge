```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/cobalt.yaml
sed -i 's|deprecated_ci_target|name: cobalt|g' /opt/gitops/flux/cobalt.yaml
cat /opt/gitops/flux/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cobalt.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
