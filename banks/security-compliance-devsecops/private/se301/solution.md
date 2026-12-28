```bash
grep -n 'LEGACY_DRIFT_SE301' /etc/vault/policies/ing.hcl
sed -i 's|LEGACY_DRIFT_SE301|secret/data/ing/*|g' /etc/vault/policies/ing.hcl
cat /etc/vault/policies/ing.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/ing.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
