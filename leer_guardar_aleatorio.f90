program leer_guardar_aleatorio
    implicit none
    integer, parameter :: max_lineas = 100
    integer, parameter :: max_long = 255
    character(len=max_long), dimension(max_lineas) :: lineas
    integer :: num_lineas
    integer :: i
    integer :: io_estado
    character(len=20) :: nombre_salida
    integer :: num_aleatorio
    integer, allocatable :: seed(:)
    integer :: n

    ! Inicializar la semilla para números aleatorios
    call random_seed(size = n)
    allocate(seed(n))
    call system_clock(count=n)  ! Obtener un valor único basado en el reloj del sistema
    seed = n  ! Asignar este valor a todos los elementos del array
    call random_seed(put = seed)
    deallocate(seed)

    ! Leer datos del archivo de entrada
    open(unit=10, file='datos_entrada.txt', status='old', action='read', iostat=io_estado)
    if (io_estado /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada'
        stop
    end if

    num_lineas = 0
    do i = 1, max_lineas
        read(10, '(A)', iostat=io_estado) lineas(i)
        if (io_estado /= 0) exit
        num_lineas = num_lineas + 1
    end do

    close(10)

    ! Generar número aleatorio para el nombre del archivo
    call random_int(10000, 99999, num_aleatorio)
    
    ! Crear nombre de archivo aleatorio
    write(nombre_salida, '(A,I0,A)') 'salida_', num_aleatorio, '.txt'

    ! Escribir datos en el archivo de salida
    open(unit=20, file=trim(nombre_salida), status='replace', action='write', iostat=io_estado)
    if (io_estado /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida'
        stop
    end if

    do i = 1, num_lineas
        write(20, '(A)') trim(lineas(i))
    end do

    close(20)

    print *, 'Datos leídos de datos_entrada.txt'
    print *, 'Datos escritos en ', trim(nombre_salida)

end program leer_guardar_aleatorio

! Subrutina para generar un número entero aleatorio en un rango
subroutine random_int(min_val, max_val, result)
    implicit none
    integer, intent(in) :: min_val, max_val
    integer, intent(out) :: result
    real :: r

    call random_number(r)
    result = min_val + int(r * (max_val - min_val + 1))
    if (result > max_val) result = max_val
end subroutine random_int