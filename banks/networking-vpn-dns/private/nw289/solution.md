```bash
grep -n 'LEGACY_DRIFT_NW289' /etc/nftables.d/mesh.nft
sed -i 's|LEGACY_DRIFT_NW289|table inet mesh_filter|g' /etc/nftables.d/mesh.nft
cat /etc/nftables.d/mesh.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/mesh.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
