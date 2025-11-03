# Nim Template for Generating Repetitive Code
# This template demonstrates how to use Nim's macro system to generate repetitive code

import macros

# Template to generate repetitive getter and setter methods
template generateAccessors(typeName: untyped, fieldName: untyped, fieldType: untyped) =
  proc `get fieldName`()*: fieldType =
    result = typeName.fieldName

  proc `set fieldName`(value: fieldType) =
    typeName.fieldName = value

# Template to generate repetitive enum operations
template generateEnumOps(enumType: untyped) =
  proc toString(e: enumType): string =
    case e:
      of enumType.low..enumType.high:
        result = $e

  proc fromString(s: string): enumType =
    result = parseEnum[enumType](s)

# Template to generate repetitive container operations
template generateContainerOps(containerType: untyped, elementType: untyped) =
  proc addElement(c: var containerType, element: elementType) =
    c.add(element)

  proc getElement(c: containerType, index: int): elementType =
    result = c[index]

  proc size(c: containerType): int =
    result = c.len

# Example usage of the templates
type
  Person = object
    name: string
    age: int

  Color = enum
    Red, Green, Blue

  NumberList = seq[int]

# Generate accessors for Person
var personInstance: Person
generateAccessors(personInstance, name, string)
generateAccessors(personInstance, age, int)

# Generate enum operations for Color
generateEnumOps(Color)

# Generate container operations for NumberList
generateContainerOps(seq[int], int)

# Template for generating repetitive test cases
template generateTests(testName: string, testCases: seq[tuple[input, expected: untyped]]) =
  echo "Running tests for ", testName
  for i, testCase in testCases:
    let result = testCase.input
    if result == testCase.expected:
      echo "Test ", i+1, ": PASSED"
    else:
      echo "Test ", i+1, ": FAILED - Expected ", testCase.expected, ", got ", result

# Template for generating repetitive validation functions
template validateRange(value: untyped, minVal: untyped, maxVal: untyped): untyped =
  if value >= minVal and value <= maxVal:
    true
  else:
    false

# Template for generating repetitive initialization code
template initObject(obj: untyped, fields: varargs[(untyped, untyped)]) =
  for field, value in fields:
    obj.field = value

# Template for generating repetitive comparison functions
template generateComparisons(T: untyped) =
  proc equals(a, b: T): bool =
    result = a == b

  proc notEquals(a, b: T): bool =
    result = a != b

when isMainModule:
  # Example usage
  var colors = @["Red", "Green", "Blue"]
  for color in colors:
    try:
      let parsedColor = parseEnum[Color](color)
      echo "Parsed: ", toString(parsedColor)
    except:
      echo "Could not parse: ", color

  var numbers: seq[int] = @[]
  addElement(numbers, 42)
  addElement(numbers, 24)
  echo "Numbers size: ", size(numbers)
  echo "First element: ", getElement(numbers, 0)

  # Test the validation template
  let testValue = 7
  if validateRange(testValue, 1, 10):
    echo "Value ", testValue, " is in range [1, 10]"
  else:
    echo "Value ", testValue, " is out of range [1, 10]"

  # Example test cases
  let testCases = @[("input1", "expected1"), ("input2", "expected2")]
  generateTests("ExampleFunction", testCases)