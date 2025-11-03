/**
 * Sealed class to represent different states
 */
sealed class State {
    object Loading : State()
    object Success : State()
    object Error : State()
    data class Data(val content: String) : State()
}

// Example usage
fun main() {
    val states = listOf(
        State.Loading,
        State.Success,
        State.Error,
        State.Data("Sample data")
    )
    
    states.forEach { state ->
        when (state) {
            is State.Loading -> println("Currently loading...")
            is State.Success -> println("Operation successful!")
            is State.Error -> println("An error occurred!")
            is State.Data -> println("Data received: ${state.content}")
        }
    }
}