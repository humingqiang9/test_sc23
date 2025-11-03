open System

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = System.Random()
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

// Exemplo de uso
let sampleData = [1; 5; 3; 8; 12; 15; 7; 20; 9; 11]
let processedData = processDataPipeline sampleData

printfn "Dados originais: %A" sampleData
printfn "Dados processados: %A" processedData

let randomFileName = generateRandomFileName ".txt"
printfn "Nome do arquivo aleatório gerado: %s" randomFileName

printfn "\nDemonstração do uso do pipeline concluída."