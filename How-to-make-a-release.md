# Update Documentation


Look at https://metacpan.org/release/Bio-BPWrapper for any problems

Look at file `Changes`,  compare with git log and update

Merge whatever changes are in wiki into various pods. Most likely there will
be no changes.

To update in the other direction...

Have `p5-bpwrapper` and `p5-bpwrapper.wiki` checked out under the same directory and
run:

     $ cd p5-bpwrapper/util
     $ perl ./pod2wiki
	 $ cd ../../p5-bpwrapper.wiki
	 $ git commit -m 'Update wiki docs from Perl POD' .
	 $ git push


# Update version number

Get into the github repository directory:

Find version number in `lib/Bio/BPWrapper.pm`

```console
  $ cd ... /p5-bpwrapper
```

```
Check `$VERSION` in `lib/Bio/BPWrapper.pm`
```

update version and

export VERSION=1.11 # or whatever it says


Then run:

```console

  $ perl ./Build.PL
```

to get the new version in.

# Build distribution tarball

Check changes to documentation [on the wiki](https://github.com/bioperl/p5-wrapper/wiki).

Look especially in the [[bioaln]], [[biopop]], [[bioseq]], and [[biotree]] pages.

If that's okay, pull in the wiki doc into the corresponding command-line scripts:

```console

  $ (cd util && perl ./update_pod)
```

Now check the distribution:

```console

  $ make check
  $ make distcheck
```

# Commit this

```console
$ BPW_VERSION=1.10 # or whatever it says in lib/Bio/BPWrapper.pm
$ git commit -m"Get ready for release $BPW_VERSION" .
```

# Make ChangeLog and update Changes file

```console
$ make ChangeLog
```

Update Changes file from ChangeLog.

```console
$ git commit --amend .
$ git push
```


# Check goodness so far

Check Travis results.

The below assumes that you have Bio::Perl already installed.

```console
source util/gh-test.sh
```

# Build tarball and get it onto CPAN

```
$ make dist
```

Login to PAUSE at https://pause.perl.org/
(You should previously have set up a CPAN PAUSE account.)

On the left-hand side is an upload button. That will allow you to choose a file on your computer.

upload `/src/external-vcs/Bio-BPWrapper-${BPW_VERSION}.tar.gz`

# Tag release:
```console
echo git tag release-${BPW_VERSION}
git tag release-${BPW_VERSION}
git push --tags
```

_Optional:_

Update version in `lib/Bio/BPWrapper.pm`: add _01 for testing branch
