```bash
grep -n 'LEGACY_DRIFT_NW254' /etc/nftables.d/cedar.nft
sed -i 's|LEGACY_DRIFT_NW254|table inet cedar_filter|g' /etc/nftables.d/cedar.nft
cat /etc/nftables.d/cedar.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/cedar.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
