Setup:

  $ . $TESTDIR/setup.sh
  $ printf 'what\n' > blah.txt
  $ printf 'ever\n' >> blah.txt
  $ printf 'whatever\n' >> blah.txt

Multiline:

  $ ag 'wh[^w]+er' .
  blah.txt:1:what
  blah.txt:2:ever
  blah.txt:3:whatever

No multiline:

  $ ag --nomultiline 'wh[^w]+er' .
  blah.txt:3:whatever

Multiline explicit:

  $ ag '^wh[^w\n]+er$' .
  blah.txt:3:whatever

Print only the matched bytes across the newline:

  $ ag -o 'at\nev' blah.txt
  at
  ev

Resume highlighting on the second line and stop at the end of the match:

  $ ag --color -o 'at\nev' blah.txt
  \x1b[30;43mat (esc)
  \x1b[0m\x1b[K\x1b[30;43mev\x1b[0m\x1b[K (esc)

Multiline matches also work without a final newline:

  $ printf 'what\never' > no-newline.txt
  $ ag 'at\nev' no-newline.txt
  1:what
  2:ever
