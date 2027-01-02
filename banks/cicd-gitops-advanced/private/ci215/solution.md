```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/horizon.yaml
sed -i 's|legacy_runner_stage|name: horizon|g' /opt/gitops/flux/horizon.yaml
cat /opt/gitops/flux/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/horizon.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
