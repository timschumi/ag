  $ . $TESTDIR/setup.sh
  $ mkdir -p project/project
  $ printf 'hello world\n' > project/test.txt
  $ printf 'hello inner world\n' > project/project/test.txt
  $ printf 'hello ignored world\n' > project/ignored.txt
  $ printf 'project\n/ignored.*\n' > project/.gitignore

Ensure that a pattern in a subdirectory only affects that subdirectory:

  $ ag 'hello'
  project/test.txt:1:hello world

Ensure that our target path handling does not affect scope tracking:

  $ ag 'hello' .
  project/test.txt:1:hello world
  $ ag 'hello' project
  project/test.txt:1:hello world
  $ ag 'hello' ./project
  project/test.txt:1:hello world
  $ ag 'hello' "$(pwd)"
  /.*/project/test.txt:1:hello world (re)

Ensure that directly targeting ignored files searches them still:
  $ ag 'hello' project/project
  project/project/test.txt:1:hello inner world
  $ ag 'hello' project/project/test.txt
  1:hello inner world
