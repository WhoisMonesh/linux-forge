```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/kite.yaml
sed -i 's|deprecated_ci_target|name: kite|g' /opt/gitops/flux/kite.yaml
cat /opt/gitops/flux/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/kite.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
