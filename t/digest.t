#!/usr/bin/env perl

use strict;
use warnings;

use Test::More tests => 7;

# To find Digest::Dummy
use lib 't/lib';

use Digest;

$@ = "rt#50663";
my $d;
$d = Digest->new("Dummy");
is $@, "rt#50663";
is $d->digest, "ooo";

$d = Digest->Dummy;
is $d->digest, "ooo";

$Digest::MMAP{"Dummy-24"} = [ ["NotThere"], "NotThereEither", [ "Digest::Dummy", 24 ] ];
$d = Digest->new("Dummy-24");
is $d->digest, "24";

# new() without an algorithm should croak clearly
ok !eval { Digest->new() },       "new() with no args dies";
like $@, qr/No digest algorithm/, "...with a clear error message";

ok !eval { Digest->new("") },     "new('') with empty string dies";

