```bash
grep -n 'LEGACY_DRIFT_NW285' /etc/nftables.d/lunar.nft
sed -i 's|LEGACY_DRIFT_NW285|table inet lunar_filter|g' /etc/nftables.d/lunar.nft
cat /etc/nftables.d/lunar.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/lunar.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
