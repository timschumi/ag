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

max-count behaves similarly to non-stdin searches:

  $ printf "blah\n" > count1.txt
  $ printf "blah2\n" >> count1.txt
  $ printf "blah2\n" > count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt
  $ printf "blah2\n" >> count2.txt # 10 lines
  $ ag --max-count 1 blah < count1.txt
  ERR: Too many matches in . Skipping the rest of this file.
  blah
  $ ag --max-count 2 blah < count1.txt
  blah
  ERR: Too many matches in . Skipping the rest of this file.
  blah2
#  TODO: Highly broken due to line-by-line search
#  $ ag --count --max-count 10 blah < count2.txt
#  ERR: Too many matches in . Skipping the rest of this file.
#  10
