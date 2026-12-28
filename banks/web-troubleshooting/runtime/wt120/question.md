# Fix Apache Invalid Directive Syntax (identity)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-identity.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
