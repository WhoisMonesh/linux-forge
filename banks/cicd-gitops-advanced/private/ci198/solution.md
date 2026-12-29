```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/comet.yaml
sed -i 's|deprecated_ci_target|name: comet|g' /opt/gitops/flux/comet.yaml
cat /opt/gitops/flux/comet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/comet.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
