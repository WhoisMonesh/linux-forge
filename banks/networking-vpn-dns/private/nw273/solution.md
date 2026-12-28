```bash
grep -n 'LEGACY_DRIFT_NW273' /etc/nftables.d/harbor.nft
sed -i 's|LEGACY_DRIFT_NW273|table inet harbor_filter|g' /etc/nftables.d/harbor.nft
cat /etc/nftables.d/harbor.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/harbor.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
