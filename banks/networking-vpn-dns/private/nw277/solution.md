```bash
grep -n 'LEGACY_DRIFT_NW277' /etc/nftables.d/jade.nft
sed -i 's|LEGACY_DRIFT_NW277|table inet jade_filter|g' /etc/nftables.d/jade.nft
cat /etc/nftables.d/jade.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/jade.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
