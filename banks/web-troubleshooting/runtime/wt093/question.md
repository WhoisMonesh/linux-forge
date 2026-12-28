# Fix Apache Invalid Directive Syntax (cdn)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-cdn.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
