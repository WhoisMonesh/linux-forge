Inspect `/etc/vault/policies/edge.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/edge/*` without deleting the rest of the file.
