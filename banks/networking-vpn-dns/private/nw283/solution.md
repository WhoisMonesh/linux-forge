```bash
grep -n 'LEGACY_DRIFT_NW283' /etc/nftables.d/legacy.nft
sed -i 's|LEGACY_DRIFT_NW283|table inet legacy_filter|g' /etc/nftables.d/legacy.nft
cat /etc/nftables.d/legacy.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/legacy.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
