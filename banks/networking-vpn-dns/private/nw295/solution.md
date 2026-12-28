```bash
grep -n 'LEGACY_DRIFT_NW295' /etc/nftables.d/oasis.nft
sed -i 's|LEGACY_DRIFT_NW295|table inet oasis_filter|g' /etc/nftables.d/oasis.nft
cat /etc/nftables.d/oasis.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/oasis.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
