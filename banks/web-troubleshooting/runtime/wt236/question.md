# Fix Apache SSL Disabled Flag (graphql)

Production incident on **`graphql`**: `/etc/apache2/sites-enabled/fixssl-graphql.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
