Inspect `/etc/nftables.d/node.nft` first to locate the drifted setting. Update the line so it enforces `table inet node_filter` without deleting the rest of the file.
