```bash
grep -n 'LEGACY_DRIFT_FI077' /opt/idp/crossplane/cache.yaml
sed -i 's|LEGACY_DRIFT_FI077|name: cache-db|g' /opt/idp/crossplane/cache.yaml
cat /opt/idp/crossplane/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
