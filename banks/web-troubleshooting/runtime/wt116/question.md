# Fix Apache Invalid Directive Syntax (graphql)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-graphql.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
