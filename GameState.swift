enum GameState {
    case loading(progress: Double)
    case playing(currentLevel: Int, playerScore: Int)
    case paused(reason: String)
    case gameOver(finalScore: Int, playerName: String)
    case error(message: String, code: Int)
}

// Exemplo de uso:
let state1 = GameState.loading(progress: 0.5)
let state2 = GameState.playing(currentLevel: 3, playerScore: 1500)
let state3 = GameState.paused(reason: "Pausado pelo jogador")
let state4 = GameState.gameOver(finalScore: 3200, playerName: "João")
let state5 = GameState.error(message: "Falha de conexão", code: 404)

print(state1)
print(state2)
print(state3)
print(state4)
print(state5)