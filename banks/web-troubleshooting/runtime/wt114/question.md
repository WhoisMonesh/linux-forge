# Fix Apache Invalid Directive Syntax (gateway)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-gateway.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
