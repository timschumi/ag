Setup:

  $ alias ag="$TESTDIR/../ag --noaffinity --nocolor --workers=1"
  $ printf 'blah\n' > ./blah.txt

Feed blah.txt from stdin:

  $ ag 'blah' < ./blah.txt
  blah
