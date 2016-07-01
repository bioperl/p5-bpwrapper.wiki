# Update version number

Get into the github repository directory:

```console
  $ cd ... /p5-bpwrapper
```
Check `$VERSION` in `lib/Bio/BPWrapper.pm`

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
$ BPW_VERSION=1.08 # or whatever it says in lib/Bio/BPWrapper.pm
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
gh_dir=$(pwd)
short_name=$(basename $gh_dir)
perl_list=$(perlbrew list | sed -e 's/[ *] perl-//')
cd /tmp && rm -fr p5-bpwrapper; git clone $gh_dir
cd /tmp/$short_name
for perl in $perl_list ; do echo $perl; perlbrew use $perl && perl ./Build.PL >/dev/null && ./Build && make check | grep '^Result:'; echo '---'; done
```

# Build tarball and get it onto CPAN

```
$ cd $gh_dir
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
