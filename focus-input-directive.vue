<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input won't be focused automatically" />
    <br><br>
    <button @click="showInput = !showInput">Toggle Input</button>
    <input v-if="showInput" v-focus type="text" placeholder="Dynamically added focused input" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  data() {
    return {
      showInput: false
    }
  },
  directives: {
    focus: {
      // Directive definition
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>