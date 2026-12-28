```bash
grep -n 'LEGACY_DRIFT_NW294' /etc/nftables.d/nova.nft
sed -i 's|LEGACY_DRIFT_NW294|table inet nova_filter|g' /etc/nftables.d/nova.nft
cat /etc/nftables.d/nova.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/nova.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
