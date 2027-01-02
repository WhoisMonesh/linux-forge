```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/carbon.yaml
sed -i 's|legacy_runner_stage|name: carbon|g' /opt/gitops/flux/carbon.yaml
cat /opt/gitops/flux/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/carbon.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
