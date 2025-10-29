object SumFunction {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Sum of $exampleList is: ${sumList(exampleList)}")
    
    val emptyList = List[Int]()
    println(s"Sum of empty list is: ${sumList(emptyList)}")
    
    val negativeList = List(-1, -2, -3)
    println(s"Sum of $negativeList is: ${sumList(negativeList)}")
  }
}