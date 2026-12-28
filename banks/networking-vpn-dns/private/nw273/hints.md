Inspect `/etc/nftables.d/harbor.nft` first to locate the drifted setting. Update the line so it enforces `table inet harbor_filter` without deleting the rest of the file.
