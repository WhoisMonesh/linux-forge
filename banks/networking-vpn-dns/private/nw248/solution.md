```bash
grep -n 'LEGACY_DRIFT_NW248' /etc/nftables.d/omega.nft
sed -i 's|LEGACY_DRIFT_NW248|table inet omega_filter|g' /etc/nftables.d/omega.nft
cat /etc/nftables.d/omega.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/omega.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
