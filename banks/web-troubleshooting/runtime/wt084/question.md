# Fix Apache Invalid Directive Syntax (api)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-api.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
