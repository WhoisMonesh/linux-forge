```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/ember.yaml
sed -i 's|deprecated_ci_target|name: ember|g' /opt/gitops/flux/ember.yaml
cat /opt/gitops/flux/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/ember.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
