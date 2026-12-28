```bash
grep -n 'LEGACY_DRIFT_NW250' /etc/nftables.d/atlas.nft
sed -i 's|LEGACY_DRIFT_NW250|table inet atlas_filter|g' /etc/nftables.d/atlas.nft
cat /etc/nftables.d/atlas.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/atlas.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
