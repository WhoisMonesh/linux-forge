# Fix Apache Invalid Directive Syntax (analytics)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-analytics.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
