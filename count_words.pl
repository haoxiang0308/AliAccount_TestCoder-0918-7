#!/usr/bin/perl
use strict;
use warnings;
use Digest::SHA qw(sha256_hex);
use Time::HiRes qw(gettimeofday);

# Texto de exemplo para contar palavras
my $text = "O gato gosta de comer peixe. O peixe nada no rio. O gato observa o peixe do telhado.";

# Normalizar o texto para minúsculas
$text =~ s/[^a-zA-Z\s]/ /g;
$text = lc($text);

# Usar um hash para contar as palavras
my %word_count;

for my $word (split /\s+/, $text) {
    $word_count{$word}++;
}

# Gerar um nome aleatório para o arquivo usando hash e timestamp
my $time = gettimeofday();
my $random_suffix = sha256_hex($time . rand());
my $filename = "word_count_${random_suffix}.txt";

# Salvar os resultados em um arquivo
open my $fh, '>', $filename or die "Não foi possível criar o arquivo: $!";
print $fh "Contagem de palavras:\n";
print $fh "=" x 30 . "\n\n";

for my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close $fh;

print "Arquivo salvo com sucesso: $filename\n\n";
print "Conteúdo do arquivo:\n";
print "-" x 30 . "\n";
open my $read_fh, '<', $filename or die "Não foi possível ler o arquivo: $!";
while (<$read_fh>) {
    print;
}
close $read_fh;
