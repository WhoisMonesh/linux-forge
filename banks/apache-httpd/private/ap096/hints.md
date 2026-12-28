Inspect `/etc/apache2/conf-available/proxy-graphql.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9235/graphql` without deleting the rest of the file.
