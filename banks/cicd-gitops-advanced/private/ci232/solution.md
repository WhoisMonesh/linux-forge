```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/nimbus.yaml
sed -i 's|legacy_runner_stage|name: nimbus|g' /opt/gitops/flux/nimbus.yaml
cat /opt/gitops/flux/nimbus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nimbus.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
