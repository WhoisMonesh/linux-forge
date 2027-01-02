```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/falcon.yaml
sed -i 's|legacy_runner_stage|name: falcon|g' /opt/gitops/flux/falcon.yaml
cat /opt/gitops/flux/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/falcon.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
