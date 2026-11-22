  $ . $TESTDIR/setup.sh
  $ mkdir -p fixture/keep fixture/omit
  $ printf 'needle\n' > fixture/keep/input.txt
  $ printf 'needle\n' > fixture/omit/input.txt

Exclude only paths that match the filter:

  $ ag --ackmate --ackmate-dir-filter '^/fixture/omit$' needle ./fixture
  :fixture/keep/input.txt
  1;0 6:needle

Match against the search-relative path when the target is absolute:

  $ ag --ackmate --ackmate-dir-filter '^/omit$' needle "$(pwd)/fixture"
  :/.*/fixture/keep/input\.txt (re)
  1;0 6:needle
