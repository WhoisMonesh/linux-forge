Inspect `/etc/vault/policies/cli.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/cli/*` without deleting the rest of the file.
