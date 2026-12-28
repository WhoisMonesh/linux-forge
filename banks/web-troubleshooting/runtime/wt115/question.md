# Fix Apache Invalid Directive Syntax (geo)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-geo.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
