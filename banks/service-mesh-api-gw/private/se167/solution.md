```bash
grep -n 'LEGACY_DRIFT_SE167' /etc/envoy/clusters/git.yaml
sed -i 's|LEGACY_DRIFT_SE167|name: git_cluster|g' /etc/envoy/clusters/git.yaml
cat /etc/envoy/clusters/git.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
