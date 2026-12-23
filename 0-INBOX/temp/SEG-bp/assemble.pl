use utf8; use strict; binmode STDOUT,':utf8';
sub rd { open my $h,'<:raw',$_[0] or die "$_[0]"; local $/; my $t=<$h>; utf8::decode($t); $t }
my @u; for (split /\n/,rd('units.tsv')) { my ($n,$s)=split /\t/,$_,2; $u[$n]=$s }
my $N=$#u; my %start; my $prev=0;
for my $c (1..8) { for (split /\r?\n/,rd("out_$c.tsv")) { next unless /\S/; my ($n,$f)=split /\t/; die "bad line out_$c: $_" unless $n=~/^\d+$/; die "order $c $n" unless $n>$prev && $n<=$N; $start{$n}=$f//''; $prev=$n }
  my ($first)=split /\t/,rd("chunk_$c.txt"),2; die "chunk $c first unit $first missing" unless exists $start{$first} }
my @s=sort {$a<=>$b} keys %start; my (@blocks,@type,@from);
for my $i (0..$#s) { my $a=$s[$i]; my $b=$i<$#s?$s[$i+1]-1:$N; my @x=@u[$a..$b];
  my $v=$start{$a}=~/v/; my $t; if($v){ $t=join("\n",map {my $y=$_; $y=~s/\s+$//; $y=~s/^\s+//; $y} @x) } else { $t=join('',@x); $t=~s/\s+$//; $t=~s/^\s+// }
  push @blocks,$t; push @type,$v?1:0; push @from,$a }
my $snap=rd('source-snapshot.md'); my ($fm,$body)=$snap=~/\A(---\n.*?\n---\n)(.*)\z/s;
my $out=$fm."\n".join("\n\n",@blocks)."\n";
sub sq { my $s=shift; $s=~s/\s+//g; $s }
die "TEXT CHANGED\n" unless sq($out) eq sq($snap);
open my $o,'>:raw',"out.md" or die; my $e=$out; utf8::encode($e); print $o $e; close $o;
# QC
my (@len,@mid,@long);
for my $i (0..$#blocks) { my $n=()=$blocks[$i]=~/[\x{0f40}-\x{0fbc}]+/g; push @len,$n unless $type[$i];
  push @mid,$from[$i] if !$type[$i] && $i<$#blocks && !$type[$i+1] && $blocks[$i]=~/(ཞིང་|ཅིང་|ཤིང་|སྟེ|ཏེ|དེ།?(?=$)|ནས)།$/ && $blocks[$i]!~/(སྟེ|ཏེ)། །$/;
  push @long,"$from[$i]($n)" if $n>250 }
my @l=sort {$a<=>$b} @len;
printf "blocks %d verse %d prose %d; prose syllables median %d, 90%% %d, max %d\n",scalar @blocks,scalar(grep {$_} @type),scalar(@len),$l[@l/2],$l[@l*0.9],$l[-1];
print "over250: @long\nprose ending mid-sentence before prose: ",scalar(@mid),": @mid\n";
