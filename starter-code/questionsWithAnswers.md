# Quiz Questions With Answers

## Question 1 - [1 marks]

**Category:** Primitive and Object Arrays

Why are arrays used in programming?

- To store a single value of any type
  _Arrays store multiple values, not just one._
- To store many values of the same type efficiently
  _This is correct._
- To store only numbers in sequential order
  _Arrays can hold many data types, not only numbers._
- To replace all loops in code
  _Loops often work together with arrays; arrays do not replace loops._

## Question 2 - [1 marks]

**Category:** Primitive and Object Arrays

What happens when you read a number into the same variable n repeatedly in a loop?

- Each number is stored permanently
  _A single variable holds only one value at a time._
- The previous number is overwritten
  _This is correct._
- The numbers are all added automatically
  _Only if you add them to a sum explicitly._
- A syntax error occurs
  _This is valid Java syntax._

## Question 3 - [1 marks]

**Category:** Primitive and Object Arrays

In Java, how do you declare an array of 10 integers?

- int numbers = new int(10);
  _Parentheses are not used for array creation._
- int numbers[] = new int[10];
  _This is correct._
- numbers = new int[10];
  _Missing the type in the declaration._
- int numbers = [10];
  _Invalid Java syntax._

## Question 4 - [1 marks]

**Category:** Primitive and Object Arrays

What is the default value for elements in a new int array?

- 1
  _Default is not 1._
- null
  _Only object references default to null._
- 0
  _This is correct._
- undefined
  _Java assigns defined default values._

## Question 5 - [1 marks]

**Category:** Primitive and Object Arrays

How are array elements accessed in Java?

- Using the get() method
  _Java arrays do not have a get() method._
- By index starting at 0
  _This is correct._
- By key names
  _That applies to maps, not arrays._
- Randomly
  _Elements are accessed by index positions._

## Question 6 - [1 marks]

**Category:** Primitive and Object Arrays

What will System.out.println(numbers[2]) print if numbers[2] has been set to 18?

- 0
  _0 would be the default before assignment._
- 2
  _2 is the index, not the value._
- 18
  _This is correct._
- null
  _Only object arrays can contain null references._

## Question 7 - [1 marks]

**Category:** Primitive and Object Arrays

What does numbers.length return?

- The last index used
  _The last index is length - 1._
- The total capacity of the array
  _This is correct._
- The number of elements currently populated
  _Java does not track the populated count separately._
- The sum of all elements
  _You must compute sums explicitly._

## Question 8 - [1 marks]

**Category:** Primitive and Object Arrays

What is the main rule when dealing with input data, as described in the slides?

- Never store input data
  _You generally want to keep inputs for later use._
- Always lose old input
  _We aim not to lose inputs._
- Never lose input data
  _This is correct._
- Avoid loops with input
  _Loops are typically used to process input and arrays._

## Question 9 - [1 marks]

**Category:** Primitive and Object Arrays

Which of the following is a valid declaration for an array of String objects?

- String words = new String(4);
  _Invalid: missing array brackets and uses parentheses._
- String[] words = new String[4];
  _Valid declaration._
- String words[] = {"Dog", "Cat"};
  _Valid initialization with literals._
- Both B and C
  _This is correct._

## Question 10 - [1 marks]

**Category:** Primitive and Object Arrays

What happens if an array index outside its range is accessed?

- Java assigns a default value
  _No default assignment beyond bounds._
- Java ignores the statement
  _An exception is thrown._
- Java throws an ArrayIndexOutOfBoundsException
  _This is correct._
- The program exits successfully
  _The exception interrupts normal flow._

## Question 11 - [1 marks]

**Category:** Primitive and Object Arrays

How do you print all elements of an array named words?

- System.out.println(words);
  _Prints the reference, not the contents._
- for (int i = 0; i 
  _This is correct._
- System.out.println(words[i]);
  _Missing the loop._
- print(words.all());
  _Invalid Java code._

## Question 12 - [1 marks]

**Category:** Primitive and Object Arrays

What kind of data can arrays in Java store?

- Only primitive data types
  _Arrays can also store objects._
- Only objects
  _Arrays can also store primitives._
- Both primitive types and objects
  _This is correct._
- Only Strings
  _Strings are just one kind of object._

## Question 13 - [1 marks]

**Category:** Primitive and Object Arrays

In an array Person[] friends = new Person[4], what does each element initially contain?

- A new Person object
  _Objects are not automatically constructed._
- A random value
  _Java uses well-defined defaults._
- null
  _This is correct._
- Empty
  _There is no special Empty value in Java._

## Question 14 - [1 marks]

**Category:** Primitive and Object Arrays

If an array results has 15 elements but only 12 are used, how should you calculate the average?

- Divide by 15
  _This would give an incorrect average._
- Divide by 12
  _This is correct._
- Divide by results.length()
  _length gives capacity, not usage._
- Java automatically adjusts
  _Java does not track number of used elements._

## Question 15 - [1 marks]

**Category:** Primitive and Object Arrays

In a Person array, what does friends[i].printFirstName() do?

- Creates a new Person
  _No object construction occurs here._
- Calls a method on the Person object stored at index i
  _This is correct._
- Accesses an element without printing anything
  _The method name indicates it prints._
- Causes a compile error
  _Valid if the method exists and the element is non-null._

