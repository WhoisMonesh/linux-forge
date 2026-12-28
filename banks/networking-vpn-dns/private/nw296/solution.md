```bash
grep -n 'LEGACY_DRIFT_NW296' /etc/nftables.d/onyx.nft
sed -i 's|LEGACY_DRIFT_NW296|table inet onyx_filter|g' /etc/nftables.d/onyx.nft
cat /etc/nftables.d/onyx.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/onyx.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
