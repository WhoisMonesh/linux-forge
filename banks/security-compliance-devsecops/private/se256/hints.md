Inspect `/etc/vault/policies/auto.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/auto/*` without deleting the rest of the file.
