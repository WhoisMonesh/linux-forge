# Fix Apache Invalid Directive Syntax (config)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-config.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
