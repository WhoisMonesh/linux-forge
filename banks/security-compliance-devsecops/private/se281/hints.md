Inspect `/etc/vault/policies/evt.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/evt/*` without deleting the rest of the file.
