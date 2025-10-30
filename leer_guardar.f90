program leer_guardar
    implicit none
    integer, parameter :: max_line_length = 1000
    character(len=max_line_length) :: line
    character(len=20) :: random_name
    integer :: input_unit, output_unit
    integer :: io_status
    real :: rand_val
    
    ! Abrir archivo de entrada
    open(newunit=input_unit, file='datos_entrada.txt', status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede abrir el archivo de entrada datos_entrada.txt'
        stop
    end if
    
    ! Generar nombre aleatorio para el archivo de salida
    call random_seed()
    call random_number(rand_val)  ! Generamos un número aleatorio real
    write(random_name, '(z16.16)') int(rand_val * 2147483647)  ! Convertimos a entero y luego a hexadecimal
    
    ! Abrir archivo de salida con nombre aleatorio
    open(newunit=output_unit, file=trim(random_name)//'.txt', status='replace', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede crear el archivo de salida'
        close(input_unit)
        stop
    end if
    
    ! Leer del archivo de entrada y escribir en el archivo de salida
    do
        read(input_unit, '(a)', iostat=io_status) line
        if (io_status /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(a)') trim(line)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    print *, 'Datos leídos de datos_entrada.txt y guardados en ', trim(random_name)//'.txt'
end program leer_guardar