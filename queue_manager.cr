# Crystal class for managing a queue
class CrystalQueue
  def initialize
    @queue = [] of String
  end

  # Add an item to the end of the queue
  def enqueue(item : String)
    @queue << item
    puts "Added '#{item}' to the queue"
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    if @queue.empty?
      puts "Queue is empty, nothing to dequeue"
      return nil
    else
      item = @queue.shift
      puts "Removed '#{item}' from the queue"
      return item
    end
  end

  # Check the first item without removing it
  def peek : String?
    if @queue.empty?
      return nil
    else
      return @queue.first
    end
  end

  # Check if the queue is empty
  def empty? : Bool
    return @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    return @queue.size
  end

  # Display all items in the queue
  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue contents: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage:
queue = CrystalQueue.new
queue.enqueue("First")
queue.enqueue("Second")
queue.enqueue("Third")
queue.display
queue.dequeue
queue.display
puts "Queue size: #{queue.size}"
puts "Peek at first item: #{queue.peek}"