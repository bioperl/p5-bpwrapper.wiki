#!/usr/bin/env perl
use strict; use warnings;
use Test::More;
use File::Spec;
use File::Basename;

eval "use Test::Pod 1.44";
plan skip_all => "Test::Pod 1.44 required for testing POD" if $@;

my $lib=File::Spec->catfile(dirname(__FILE__), '..');

my @poddirs = qw( ../lib);
all_pod_files_ok($lib);
