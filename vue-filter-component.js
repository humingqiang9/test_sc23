// Componente Vue com propriedade computada para filtrar uma lista
// e salvar em um arquivo com nome aleatório

const { createApp } = require('vue');

// Exemplo de componente Vue
const app = createApp({
  data() {
    return {
      // Lista de exemplo
      items: [
        { id: 1, name: 'Produto A', category: 'eletrônicos', price: 100 },
        { id: 2, name: 'Produto B', category: 'vestuário', price: 50 },
        { id: 3, name: 'Produto C', category: 'eletrônicos', price: 200 },
        { id: 4, name: 'Produto D', category: 'livros', price: 30 },
        { id: 5, name: 'Produto E', category: 'vestuário', price: 80 }
      ],
      // Critério de filtro
      filterCategory: 'eletrônicos'
    }
  },
  
  // Propriedade computada que filtra a lista com base na categoria
  computed: {
    filteredItems() {
      return this.items.filter(item => item.category === this.filterCategory);
    }
  },
  
  methods: {
    // Método para salvar a lista filtrada em um arquivo com nome aleatório
    saveFilteredItems() {
      const filteredData = JSON.stringify(this.filteredItems, null, 2);
      
      // Gerar nome aleatório para o arquivo
      const randomFileName = `filtered-data-${Math.random().toString(36).substring(2, 10)}.json`;
      
      // Criar blob com os dados
      const blob = new Blob([filteredData], { type: 'application/json' });
      
      // Criar link para download
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = randomFileName;
      
      // Simular clique para download
      document.body.appendChild(a);
      a.click();
      
      // Limpar após o download
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
      
      console.log(`Arquivo salvo como: ${randomFileName}`);
    }
  }
});

// Se estiver executando em ambiente Node.js, exportar o componente
// Caso contrário, montar o app (para ambiente navegador)
if (typeof window !== 'undefined') {
  app.mount('#app');
} else {
  module.exports = app;
}

// Exemplo de uso da propriedade computada
console.log('Itens filtrados:', app.computed.filteredItems);