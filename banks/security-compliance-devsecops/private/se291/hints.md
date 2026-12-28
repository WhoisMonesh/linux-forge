Inspect `/etc/vault/policies/git.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/git/*` without deleting the rest of the file.
