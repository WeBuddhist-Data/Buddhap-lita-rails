use utf8; use strict; binmode STDOUT,':utf8';
sub rd { open my $h,'<:raw',$_[0] or die $_[0]; local $/; my $t=<$h>; utf8::decode($t); $t }
my @u; for (split /\n/,rd('units.tsv')) { my($n,$s)=split /\t/,$_,2; $u[$n]=$s }
my @end=(691,1184,1420,1582,1756,1941,2838,3163,3358,3747,3971,4200,4379,4635,4826,5117,5659,6087,6305,6714,7128,7498,7695,7959,8183,8271,8534);
die unless @end==27;
my @ord=qw(དང་པོ གཉིས་པ གསུམ་པ བཞི་པ ལྔ་པ དྲུག་པ བདུན་པ བརྒྱད་པ དགུ་པ བཅུ་པ བཅུ་གཅིག་པ བཅུ་གཉིས་པ བཅུ་གསུམ་པ བཅུ་བཞི་པ བཅོ་ལྔ་པ བཅུ་དྲུག་པ བཅུ་བདུན་པ བཅོ་བརྒྱད་པ བཅུ་དགུ་པ ཉི་ཤུ་པ ཉི་ཤུ་གཅིག་པ ཉི་ཤུ་གཉིས་པ ཉི་ཤུ་གསུམ་པ ཉི་ཤུ་བཞི་པ ཉི་ཤུ་ལྔ་པ ཉི་ཤུ་རྩ་དྲུག་པ ཉི་ཤུ་བདུན་པ);
sub ctx { my $n=shift; my $s=''; my $i=$n; while(1){ $s.=$u[$i]; my $c=()=$s=~/་/g; last if $c>=14; $i++ } $s=~s/^\s+|\s+$//g;
  my @m=$s=~/\G([^་]*་)/g; if(@m>18){ $s=join('',@m[0..17]) } $s }
my $snapflat=join('',@u[1..$#u]);
my $out="## དཀར་ཆག / Table of Contents\n\n"; my $pos=0; my $start=11;
for my $k (0..26){
  my $col=$u[$end[$k]]; my $src=$col=~/^རབ་ཏུ་བྱེད་པ/ ? $u[$end[$k]-1].$col : $col;
  my ($title)=$src=~/([^།]*?(?:བརྟག་པ|བརྟགས་པ))་ཞེས་བྱ/ or die "no title ch ".($k+1).": $src";
  $title=~s/^\s+//;
  die "ordinal ch ".($k+1) unless index($col,"བྱེད་པ་$ord[$k]")>=0;
  my $s=$start; $s++ while $u[$s]=~/^(དབུ་མ(འི་རྩ་བའི|་རྩ་བའི)་འགྲེལ་པ|བམ་པོ་)/;
  if($k==0){ $out.="* 1 ཐེག་པ་ཆེན་པོའི་གཞུང་ལུགས་ཀྱི་དོན་དམ་པ་ལ་འཇུག་པ། [[".ctx($s)."]]\n" }
  if($k==25){ $out.="* 2 ཉན་ཐོས་ཀྱི་གཞུང་ལུགས་ཀྱི་དོན་དམ་པ་ལ་འཇུག་པ། [[".ctx($s)."]]\n" }
  my $num=$k<25 ? "1.".($k+1) : "2.".($k-24);
  my $c=ctx($s); my $at=index($snapflat,$c,$pos); die "ctx not found $num" if $at<0; $pos=$at+1;
  $out.="   * $num རབ་ཏུ་བྱེད་པ་$ord[$k]། $title། [[$c]]\n";
  print "$num\tunit $s\t$title\n";
  $start=$end[$k]+1;
}
my $par=rd('out.md'); my $miss=0; while($out=~/\[\[(.*?)\]\]/g){ $miss++ if index($par,$1)<0 } print "contexts missing in paragraphed file: $miss\n";
open my $o,'>:raw','tree.md' or die; my $e=$out; utf8::encode($e); print $o $e; close $o;
