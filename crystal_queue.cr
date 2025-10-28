# Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of String
  end

  # Add an item to the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    @queue.shift
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Peek at the first item without removing it
  def peek : String?
    @queue.first?
  end

  # Display the current queue
  def display
    puts "Current queue: #{@queue}"
  end
end

# Example usage:
# crystal = Crystal.new
# crystal.enqueue("First item")
# crystal.enqueue("Second item")
# puts crystal.dequeue # => "First item"
# puts crystal.size    # => 1