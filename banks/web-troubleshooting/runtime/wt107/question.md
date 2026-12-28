# Fix Apache Invalid Directive Syntax (feed)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-feed.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
