Setup:

  $ alias ag="$TESTDIR/../ag --noaffinity --nocolor --workers=1"
  $ printf 'blah\n' > ./blah.txt

Feed blah.txt from stdin:

  $ ag 'blah' < ./blah.txt
  blah

Bound matching state against the matched end of line:

  $ printf "./the_silver_searcher/tests/word_regexp.t\n" > issue-1529.txt
  $ printf "./the_silver_searcher/the_silver_searcher.spec\n" >> issue-1529.txt
  $ printf "./the_silver_searcher/the_silver_searcher.spec.in\n" >> issue-1529.txt
  $ ag -o '[.][^.]*$' < issue-1529.txt
  .t
  .spec
  .in

Stdin searches each input line independently:

  $ printf 'what\never\n' > multiline.txt
  $ ag --multiline 'at\nev' < multiline.txt
  [1]
