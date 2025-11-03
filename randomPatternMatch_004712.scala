// Scala function demonstrating pattern matching
object PatternMatchingExample {
  
  // A function that uses pattern matching to process different types of data
  def processData(input: Any): String = input match {
    case x: Int if x > 0 => s"Positive integer: $x"
    case x: Int if x < 0 => s"Negative integer: $x"
    case 0 => "Zero"
    case x: String if x.nonEmpty => s"Non-empty string: $x"
    case "" => "Empty string"
    case x: List[_] if x.nonEmpty => s"Non-empty list with ${x.length} elements"
    case List() => "Empty list"
    case (a, b) => s"Tuple with values: $a and $b"
    case Some(value) => s"Some value: $value"
    case None => "None value"
    case _ => "Unknown type"
  }
  
  // Another example with case classes
  sealed trait Animal
  case class Dog(name: String) extends Animal
  case class Cat(name: String) extends Animal
  case class Bird(name: String) extends Animal
  
  def identifyAnimal(animal: Animal): String = animal match {
    case Dog(name) => s"$name is a dog"
    case Cat(name) => s"$name is a cat"
    case Bird(name) => s"$name is a bird"
  }
  
  def main(args: Array[String]): Unit = {
    // Test the pattern matching function
    println(processData(42))
    println(processData(-5))
    println(processData(0))
    println(processData("Hello"))
    println(processData(""))
    println(processData(List(1, 2, 3)))
    println(processData(List()))
    println(processData((10, 20)))
    println(processData(Some("test")))
    println(processData(None))
    
    // Test the animal identification
    println(identifyAnimal(Dog("Buddy")))
    println(identifyAnimal(Cat("Whiskers")))
    println(identifyAnimal(Bird("Tweety")))
  }
}

// Call main to demonstrate the functionality
PatternMatchingExample.main(Array())