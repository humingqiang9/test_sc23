open System
open System.IO

// Função que demonstra o uso de pipeline em F# para processar dados e salvar em arquivo com nome aleatório
let processAndSaveData (inputData: string list) =
    let processedData = 
        inputData
        |> List.map (fun s -> s.ToUpper())  // Converter para maiúsculas
        |> List.filter (fun s -> s.Length > 0)  // Filtrar strings vazias
        |> List.mapi (fun i s -> sprintf "%d: %s" (i + 1) s)  // Adicionar índice
        |> String.concat "\n"  // Juntar em uma única string
    
    // Gerar nome de arquivo aleatório
    let randomFileName = Path.Combine(Path.GetTempPath(), Guid.NewGuid().ToString() + ".txt")
    
    // Salvar dados processados no arquivo
    File.WriteAllText(randomFileName, processedData)
    
    // Retornar o caminho do arquivo salvo
    randomFileName

// Exemplo de uso
let exampleData = ["hello"; "world"; "fsharp"; "pipeline"; ""; "example"; "data"]

[<EntryPoint>]
let main argv =
    let filePath = processAndSaveData exampleData
    printfn "Dados processados salvos em: %s" filePath
    0