# Fix Apache Invalid Directive Syntax (booking)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-booking.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
