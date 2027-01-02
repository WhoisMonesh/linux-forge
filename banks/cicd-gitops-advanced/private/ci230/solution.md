```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/meteor.yaml
sed -i 's|legacy_runner_stage|name: meteor|g' /opt/gitops/flux/meteor.yaml
cat /opt/gitops/flux/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/meteor.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
