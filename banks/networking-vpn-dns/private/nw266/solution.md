```bash
grep -n 'table inet old_filter' /etc/nftables.d/fiber.nft
sed -i 's|table inet old_filter|table inet fiber_filter|g' /etc/nftables.d/fiber.nft
cat /etc/nftables.d/fiber.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/fiber.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
