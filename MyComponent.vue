<template>
  <div>
    <h1>Datos Cargados</h1>
    <ul>
      <li v-for="item in items" :key="item.id">
        {{ item.name }}
      </li>
    </ul>
    <p v-if="loading">Cargando...</p>
    <p v-if="error">Error: {{ error }}</p>
  </div>
</template>

<script>
export default {
  name: 'MyComponent',
  data() {
    return {
      items: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulando una llamada a una API
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      this.items = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b883;
}
</style>