```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/zeta.yaml
sed -i 's|deprecated_ci_target|name: zeta|g' /opt/gitops/flux/zeta.yaml
cat /opt/gitops/flux/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/zeta.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
