```bash
grep -n 'LEGACY_DRIFT_NW263' /etc/nftables.d/edge.nft
sed -i 's|LEGACY_DRIFT_NW263|table inet edge_filter|g' /etc/nftables.d/edge.nft
cat /etc/nftables.d/edge.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/edge.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
