// Exemplo de componente Vue com propriedade computada para filtrar uma lista
// Este exemplo demonstra como criar uma propriedade computada que filtra uma lista

export default {
  data() {
    return {
      // Lista original de itens
      items: [
        { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
        { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
        { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
        { id: 4, name: 'Cenoura', category: 'legume', price: 3.20 },
        { id: 5, name: 'Laranja', category: 'fruta', price: 3.00 },
        { id: 6, name: 'Batata', category: 'legume', price: 2.80 }
      ],
      // Termo de filtro
      searchTerm: '',
      // Categoria para filtrar
      categoryFilter: ''
    }
  },
  computed: {
    // Propriedade computada que filtra a lista com base no termo de busca e categoria
    filteredItems() {
      return this.items.filter(item => {
        // Verifica se o nome do item contém o termo de busca (case insensitive)
        const matchesSearch = this.searchTerm === '' || 
          item.name.toLowerCase().includes(this.searchTerm.toLowerCase());
        
        // Verifica se a categoria corresponde ao filtro (se algum filtro de categoria estiver definido)
        const matchesCategory = this.categoryFilter === '' || 
          item.category === this.categoryFilter;
        
        // Retorna true se ambos os critérios forem atendidos
        return matchesSearch && matchesCategory;
      });
    },
    
    // Outro exemplo: propriedade computada que filtra apenas frutas
    fruitsOnly() {
      return this.items.filter(item => item.category === 'fruta');
    },
    
    // Exemplo de propriedade computada com cálculo adicional
    expensiveItems() {
      return this.items.filter(item => item.price > 1000);
    }
  },
  methods: {
    // Método para atualizar o filtro de categoria
    setCategoryFilter(category) {
      this.categoryFilter = category;
    },
    
    // Método para limpar os filtros
    clearFilters() {
      this.searchTerm = '';
      this.categoryFilter = '';
    }
  }
}

// Exemplo de uso fora do componente (caso precise ser usado em outro contexto)
function createFilteredList(items, searchTerm = '', categoryFilter = '') {
  return items.filter(item => {
    const matchesSearch = searchTerm === '' || 
      item.name.toLowerCase().includes(searchTerm.toLowerCase());
    
    const matchesCategory = categoryFilter === '' || 
      item.category === categoryFilter;
    
    return matchesSearch && matchesCategory;
  });
}

// Exportar também como função utilitária
export { createFilteredList };