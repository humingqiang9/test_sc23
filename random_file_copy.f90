program random_file_copy
    implicit none
    character(len=100) :: input_filename, output_filename
    character(len=1000) :: line
    integer :: input_unit, output_unit, iostat, seed_size, seed_put
    integer, allocatable :: seed(:)
    
    ! Solicitar el nombre del archivo de entrada
    write(*,*) 'Ingrese el nombre del archivo de entrada:'
    read(*,*) input_filename
    
    ! Abrir archivo de entrada
    open(newunit=input_unit, file=trim(input_filename), status='old', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se pudo abrir el archivo de entrada.'
        stop
    end if
    
    ! Generar nombre aleatorio para el archivo de salida
    call random_seed(size=seed_size)
    allocate(seed(seed_size))
    call system_clock(count=seed_put)
    seed = seed_put
    call random_seed(put=seed)
    
    ! Generar un número aleatorio para el nombre del archivo
    call random_number(seed_put)
    write(output_filename, '(A,I0,A)') 'output_', int(seed_put * 1000000), '.txt'
    
    ! Abrir archivo de salida
    open(newunit=output_unit, file=trim(output_filename))
    
    ! Copiar datos del archivo de entrada al de salida
    do
        read(input_unit, '(A)', iostat=iostat) line
        if (iostat /= 0) exit
        write(output_unit, '(A)') trim(line)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    ! Mostrar el nombre del archivo generado
    write(*,*) 'Datos copiados al archivo:', trim(output_filename)
    
end program random_file_copy