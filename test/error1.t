use strict; use warnings;
use lib -e 't' ? 't' : 'test';
use Test::More tests => 4;
use IO::All;

my $t1 = io('quack');
eval {
    $t1->slurp;
};
like($@, qr{^Can't open file 'quack' for input:});

my $t2 = io('t/xxxxx');
eval {
    $t2->next;
};
like($@, qr{^Can't open directory 't/xxxxx':});

# The folder can't be made, because its parent is this file.
my $t3 = io->file("$0/xxxxx/quack")->assert;
eval {
    $t3->print("quack");
};
$TODO = "mkpath dies before throw is called";
like($@, qr{^Can't make \Q$0\E/xxxxx/:\nmkdir });
undef $TODO;

my $t4 = io->file("$0/xxxxx/quack")->assert->errors(sub { die "my handler: @_" });
eval {
    $t4->print("quack");
};
$TODO = "mkpath dies before throw is called";
like($@, qr{^my handler: Can't make \Q$0\E/xxxxx/:\nmkdir });
undef $TODO;
