```bash
grep -n 'LEGACY_DRIFT_SE278' /etc/vault/policies/docs.hcl
sed -i 's|LEGACY_DRIFT_SE278|secret/data/docs/*|g' /etc/vault/policies/docs.hcl
cat /etc/vault/policies/docs.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/docs.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
