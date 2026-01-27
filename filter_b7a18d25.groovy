// Замыкание для фильтрации списка чисел
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Замыкание, которое фильтрует четные числа
def evenFilter = { list -> 
    list.findAll { it % 2 == 0 }
}

// Замыкание, которое фильтрует числа больше 5
def greaterThanFive = { list ->
    list.findAll { it > 5 }
}

// Использование замыканий
println "Оригинальный список: $numbers"
println "Четные числа: ${evenFilter(numbers)}"
println "Числа больше 5: ${greaterThanFive(numbers)}"

// Создание универсального замыкания для фильтрации
def filterList = { list, predicate ->
    list.findAll { predicate(it) }
}

// Пример использования с разными предикатами
def isEven = { it % 2 == 0 }
def isOdd = { it % 2 != 0 }
def isGreaterThanThree = { it > 3 }

println "\nУниверсальная функция фильтрации:"
println "Четные: ${filterList(numbers, isEven)}"
println "Нечетные: ${filterList(numbers, isOdd)}"
println "Больше трех: ${filterList(numbers, isGreaterThanThree)}"
