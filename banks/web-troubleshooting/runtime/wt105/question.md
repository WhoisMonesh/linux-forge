# Fix Apache Invalid Directive Syntax (events)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-events.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
