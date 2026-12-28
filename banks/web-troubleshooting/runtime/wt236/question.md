# Fix Apache SSL Disabled Flag (graphql)

HTTPS fails on `graphql.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-graphql.conf`. Change it to **`SSLEngine on`**.
