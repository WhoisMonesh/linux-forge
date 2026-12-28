```bash
grep -n 'LEGACY_DRIFT_SE291' /etc/apisix/upstreams/git.yaml
sed -i 's|LEGACY_DRIFT_SE291|id: git-up|g' /etc/apisix/upstreams/git.yaml
cat /etc/apisix/upstreams/git.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
