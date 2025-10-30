#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array con algunos valores
my @array = (10, 20, 30, 40, 50);

# Mostrar el array original
print "Array original: @array\n";

# Manipular el array: añadir un elemento
push @array, 60;
print "Array después de añadir 60: @array\n";

# Manipular el array: eliminar el primer elemento
my $removed = shift @array;
print "Elemento removido: $removed\n";
print "Array después de shift: @array\n";

# Manipular el array: invertir el orden
@array = reverse @array;
print "Array invertido: @array\n";

# Manipular el array: ordenar
@array = sort { $a <=> $b } @array;
print "Array ordenado: @array\n";

# Generar un nombre de archivo aleatorio
my $random_filename = "archivo_" . int(rand(10000)) . ".txt";

# Guardar el array en el archivo
open(my $fh, '>', $random_filename) or die "No se puede abrir el archivo '$random_filename': $!";
print $fh "Array final: @array\n";
close($fh);

print "El array ha sido guardado en el archivo: $random_filename\n";