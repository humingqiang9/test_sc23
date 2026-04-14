<?php

/**
 * Valida un correo electrónico.
 *
 * @param string $email El correo electrónico a validar.
 * @return bool true si el correo es válido, false en caso contrario.
 */
function validarEmail($email) {
    if (!is_string($email)) {
        return false;
    }
    
    // Usar la función filter_var de PHP con FILTER_VALIDATE_EMAIL
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplos de uso:
// var_dump(validarEmail('usuario@ejemplo.com')); // true
// var_dump(validarEmail('correo-invalido'));     // false

