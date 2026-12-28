# Fix Apache Invalid Directive Syntax (docs)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-docs.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
