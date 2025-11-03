open System
open System.IO
open System.Text

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [|1..12|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String.Concat
    sprintf "%s%s" fileName extension

// Função de pipeline para processar dados
let processDataPipeline data =
    data
    |> List.map (fun x -> x * 2)                    // Dobrar os valores
    |> List.filter (fun x -> x > 10)                // Filtrar valores maiores que 10
    |> List.sort                                    // Ordenar
    |> List.map (fun x -> sprintf "Valor: %d" x)    // Converter para string formatada

// Função para salvar dados em arquivo com nome aleatório
let saveToRandomFile data =
    let fileName = generateRandomFileName ".txt"
    let filePath = Path.Combine(Environment.CurrentDirectory, fileName)
    
    let processedData = processDataPipeline data
    let content = String.concat "\n" processedData
    
    File.WriteAllText(filePath, content, Encoding.UTF8)
    printfn "Dados salvos no arquivo: %s" filePath
    filePath

// Exemplo de uso
let sampleData = [1; 5; 3; 8; 12; 15; 7; 20; 9; 11]
let filePath = saveToRandomFile sampleData

printfn "Processamento concluído. Arquivo criado: %s" filePath