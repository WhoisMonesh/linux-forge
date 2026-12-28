```bash
grep -n 'LEGACY_DRIFT_NW275' /etc/nftables.d/horizon.nft
sed -i 's|LEGACY_DRIFT_NW275|table inet horizon_filter|g' /etc/nftables.d/horizon.nft
cat /etc/nftables.d/horizon.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/horizon.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
