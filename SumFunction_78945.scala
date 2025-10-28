object NumberSummer {
  /**
   * Function that sums a list of numbers
   * @param numbers List of numbers to sum
   * @return Sum of all numbers in the list
   */
  def sumNumbers(numbers: List[Double]): Double = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumNumbersFold(numbers: List[Double]): Double = {
    numbers.foldLeft(0.0)(_ + _)
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val numberList = List(1.0, 2.0, 3.0, 4.0, 5.0)
    println(s"Sum of $numberList is: ${sumNumbers(numberList)}")
    
    val emptyList = List[Double]()
    println(s"Sum of empty list is: ${sumNumbers(emptyList)}")
    
    val mixedList = List(-1.0, 2.5, 3.7, -0.2)
    println(s"Sum of $mixedList is: ${sumNumbers(mixedList)}")
  }
}