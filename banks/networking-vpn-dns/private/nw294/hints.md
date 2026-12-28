Inspect `/etc/nftables.d/nova.nft` first to locate the drifted setting. Update the line so it enforces `table inet nova_filter` without deleting the rest of the file.
