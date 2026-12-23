use utf8; use strict; binmode STDOUT,':utf8';
open my $h,'<:raw','source-snapshot.md' or die; local $/; my $t=<$h>; utf8::decode($t);
my ($fm,$body)=$t=~/\A(---\n.*?\n---\n)(.*)\z/s or die "no frontmatter";
my $j=''; for my $l (split /\n/,$body){ next unless $l=~/\S/; $l=~s/\s+$//; $j.=($j=~/།$/ ? ' ':'').$l }
my @u; while($j=~/\G(.*?།(?:[ \t]*།)*[ \t]*)/gc){ push @u,$1 } my $rest=substr($j,pos($j)//0); push @u,$rest if length $rest;
open my $o,'>:utf8','units.tsv'; print $o $_+1,"\t",$u[$_],"\n" for 0..$#u; close $o;
# chunks: 8 groups, cut only after a chapter colophon
my @ends=grep { $u[$_]=~/རབ་ཏུ་བྱེད་པ་.*?པའོ/ } 0..$#u;
my $total=0; $total+=length for @u; my $per=$total/8; my ($acc,$n,$start)=(0,1,0); my %isend=map {$_=>1} @ends;
for my $i (0..$#u){ $acc+=length $u[$i];
  if(($isend{$i} && $acc>=$per*0.85 && $n<8) || $i==$#u){
    open my $c,'>:utf8',"chunk_$n.txt"; print $c $_+1,"\t",$u[$_],"\n" for $start..$i; close $c;
    printf "chunk %d units %d-%d chars %d\n",$n,$start+1,$i+1,$acc; $start=$i+1; $acc=0; $n++ } }
print "units ",scalar(@u),"; chapter ends ",scalar(@ends),"\n";
