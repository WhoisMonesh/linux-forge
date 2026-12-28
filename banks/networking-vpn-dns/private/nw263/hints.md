Inspect `/etc/nftables.d/edge.nft` first to locate the drifted setting. Update the line so it enforces `table inet edge_filter` without deleting the rest of the file.
