program leer_guardar_aleatorio
    implicit none
    character(len=100) :: input_file = 'datos_entrada.txt'
    character(len=100) :: output_file
    character(len=1000) :: linea
    integer :: input_unit, output_unit
    integer :: io_status
    integer :: random_int
    real :: random_real
    
    ! Obtener unidades de archivo libres
    open(newunit=input_unit, file=input_file, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada: ', trim(input_file)
        stop
    end if
    
    ! Generar un nombre aleatorio para el archivo de salida
    call random_seed()
    call random_number(random_real)
    random_int = int(random_real * 1000000)  ! Convertir a entero entre 0 y ~1000000
    write(output_file, '(A,I0,A)') 'salida_', random_int, '.txt'
    
    ! Abrir archivo de salida con el nombre aleatorio
    open(newunit=output_unit, file=output_file, status='replace', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida: ', trim(output_file)
        close(input_unit)
        stop
    end if
    
    print *, 'Leyendo de: ', trim(input_file)
    print *, 'Guardando en: ', trim(output_file)
    
    ! Leer línea por línea y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=io_status) linea
        if (io_status /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(A)') trim(linea)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    print *, 'Datos copiados exitosamente.'
    
end program leer_guardar_aleatorio