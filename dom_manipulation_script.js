// Script para manipular o DOM e salvar em arquivo com nome aleatório

// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const length = 10;
    
    for (let i = 0; i < length; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return `${result}.${extension}`;
}

// Função para manipular o DOM e alterar o texto de um elemento
function manipulateDOM() {
    // Verifica se estamos no navegador ou em Node.js
    if (typeof document !== 'undefined') {
        // Ambiente do navegador
        console.log('Executando no navegador');
        
        // Procura por um elemento com ID específico ou cria um se não existir
        let targetElement = document.getElementById('target-text');
        
        if (!targetElement) {
            // Se não existir, cria um elemento
            targetElement = document.createElement('div');
            targetElement.id = 'target-text';
            targetElement.style.padding = '10px';
            targetElement.style.margin = '10px';
            targetElement.style.border = '1px solid #ccc';
            document.body.appendChild(targetElement);
        }
        
        // Altera o texto do elemento
        const newText = 'Texto alterado pelo script DOM!';
        targetElement.textContent = newText;
        targetElement.style.backgroundColor = '#f0f0f0';
        
        console.log('Texto do elemento alterado para:', newText);
        
        // Em um ambiente real, salvaríamos o conteúdo HTML modificado
        // Mas para salvar em arquivo, precisamos de uma implementação específica do navegador ou backend
        return { element: targetElement, text: newText };
    } else {
        // Ambiente Node.js
        console.log('Executando em Node.js');
        
        // Simula a manipulação do DOM usando JSDOM (precisaria ser instalado)
        // Para este exemplo, apenas simulamos a alteração
        const simulatedElement = {
            textContent: 'Texto alterado pelo script DOM!',
            id: 'target-text'
        };
        
        console.log('Simulando alteração de texto:', simulatedElement.textContent);
        return { element: simulatedElement, text: simulatedElement.textContent };
    }
}

// Função para salvar o conteúdo em um arquivo (funciona no navegador)
function saveToFile(content, filename) {
    if (typeof window !== 'undefined' && typeof document !== 'undefined') {
        // Ambiente do navegador
        const blob = new Blob([content], { type: 'text/plain' });
        const url = URL.createObjectURL(blob);
        
        const a = document.createElement('a');
        a.href = url;
        a.download = filename;
        
        document.body.appendChild(a);
        a.click();
        
        // Limpa após o download
        setTimeout(() => {
            document.body.removeChild(a);
            window.URL.revokeObjectURL(url);
        }, 0);
        
        console.log(`Arquivo ${filename} pronto para download`);
    } else {
        // Em Node.js, usaríamos o módulo fs
        console.log(`Simulando salvamento do arquivo ${filename} com conteúdo:`, content);
        
        if (typeof require !== 'undefined') {
            try {
                const fs = require('fs');
                fs.writeFileSync(filename, content);
                console.log(`Arquivo ${filename} salvo com sucesso!`);
            } catch (e) {
                console.error('Erro ao salvar arquivo no Node.js:', e);
            }
        }
    }
}

// Função principal
function main() {
    console.log('Iniciando script de manipulação DOM...');
    
    // Manipula o DOM
    const result = manipulateDOM();
    
    // Gera um nome de arquivo aleatório
    const randomFileName = generateRandomFileName('txt');
    
    // Conteúdo a ser salvo
    const contentToSave = `Conteúdo do elemento manipulado:\n\n${result.text}\n\nGerado em: ${new Date().toISOString()}`;
    
    // Salva em arquivo
    saveToFile(contentToSave, randomFileName);
    
    console.log('Script concluído!');
    return { fileName: randomFileName, content: contentToSave };
}

// Executa o script
if (typeof module !== 'undefined' && module.exports) {
    // Exporta para uso em Node.js
    module.exports = { main, manipulateDOM, generateRandomFileName, saveToFile };
} else {
    // Executa automaticamente no navegador
    window.onload = function() {
        main();
    };
}

// Se estiver em ambiente Node.js e for o script principal
if (typeof require !== 'undefined' && require.main === module) {
    main();
}