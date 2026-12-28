# Fix Apache Invalid Directive Syntax (export)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-export.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
