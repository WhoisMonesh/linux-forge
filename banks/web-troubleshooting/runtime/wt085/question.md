# Fix Apache Invalid Directive Syntax (assets)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-assets.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
