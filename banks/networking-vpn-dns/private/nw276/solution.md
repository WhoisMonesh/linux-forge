```bash
grep -n 'LEGACY_DRIFT_NW276' /etc/nftables.d/iron.nft
sed -i 's|LEGACY_DRIFT_NW276|table inet iron_filter|g' /etc/nftables.d/iron.nft
cat /etc/nftables.d/iron.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/iron.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
