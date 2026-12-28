```bash
grep -n 'LEGACY_DRIFT_NW259' /etc/nftables.d/core.nft
sed -i 's|LEGACY_DRIFT_NW259|table inet core_filter|g' /etc/nftables.d/core.nft
cat /etc/nftables.d/core.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/core.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
