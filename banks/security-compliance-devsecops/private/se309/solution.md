```bash
grep -n 'LEGACY_DRIFT_SE309' /etc/vault/policies/mesh.hcl
sed -i 's|LEGACY_DRIFT_SE309|secret/data/mesh/*|g' /etc/vault/policies/mesh.hcl
cat /etc/vault/policies/mesh.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/mesh.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
