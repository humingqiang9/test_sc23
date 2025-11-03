defmodule ConcorrenciaExemplo do
  # Função que será executada em cada processo filho
  def worker(nome, mensagem) do
    # Simula algum trabalho
    Process.sleep(:rand.uniform(2000))
    IO.puts("Processo #{nome}: #{mensagem}")
    {:ok, "Resultado de #{nome}"}
  end

  # Função para criar e gerenciar processos concorrentes
  def executa_concorrente do
    # Lista de tarefas a serem executadas concorrentemente
    tarefas = [
      {"Processo 1", "Executando tarefa A"},
      {"Processo 2", "Executando tarefa B"},
      {"Processo 3", "Executando tarefa C"},
      {"Processo 4", "Executando tarefa D"},
      {"Processo 5", "Executando tarefa E"}
    ]

    # Inicia múltiplos processos concorrentemente
    processos = 
      tarefas
      |> Enum.map(fn {nome, mensagem} -> 
        # Spawn de um novo processo
        spawn_link(__MODULE__, :worker, [nome, mensagem])
      end)

    # Aguarda os resultados de todos os processos
    resultados = 
      processos
      |> Enum.map(fn pid -> 
        receive do
          {:ok, resposta} -> resposta
        after
          3000 -> {:timeout, "Processo #{inspect(pid)} não respondeu"}
        end
      end)

    IO.puts("\nResultados:")
    Enum.each(resultados, &IO.inspect/1)
    
    resultados
  end

  # Exemplo usando Task para concorrência
  def executa_com_task do
    tasks = [
      Task.async(fn -> worker("Task 1", "Trabalhando com Task 1") end),
      Task.async(fn -> worker("Task 2", "Trabalhando com Task 2") end),
      Task.async(fn -> worker("Task 3", "Trabalhando com Task 3") end)
    ]

    # Aguarda os resultados
    resultados = Task.await_many(tasks, 5000)
    
    IO.puts("\nResultados com Task:")
    Enum.each(resultados, &IO.inspect/1)
    
    resultados
  end
end

# Executa o exemplo de concorrência com spawn
IO.puts("=== Executando exemplo com spawn ===")
ConcorrenciaExemplo.executa_concorrente()

IO.puts("\n=== Executando exemplo com Task ===")
ConcorrenciaExemplo.executa_com_task()

# Demonstração de monitoramento de processos
IO.puts("\n=== Demonstração de monitoramento de processos ===")
parent = self()

# Cria um processo filho que irá terminar após um tempo
child_pid = spawn(fn -> 
  Process.sleep(1000)
  exit(:normal)
end)

# Monitora o processo filho
ref = Process.monitor(child_pid)

IO.puts("Monitorando processo filho: #{inspect(child_pid)}")
IO.puts("PID do processo pai: #{inspect(parent)}")

# Aguarda mensagem de término do processo filho
receive do
  {:DOWN, ^ref, :process, ^child_pid, reason} ->
    IO.puts("Processo filho terminou com razão: #{inspect(reason)}")
after
  5000 ->
    IO.puts("Tempo limite atingido")
end