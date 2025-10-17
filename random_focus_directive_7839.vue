<template>
  <div class="container">
    <h1>Vue Custom Focus Directive Demo</h1>
    
    <div class="demo-section">
      <h3>Basic Focus Directive</h3>
      <input v-focus type="text" placeholder="This input gets focused on mount" />
    </div>
    
    <div class="demo-section">
      <h3>Focus with Delay</h3>
      <input v-focus.delay="500" type="text" placeholder="This input gets focused after 500ms" />
    </div>
    
    <div class="demo-section">
      <h3>Conditional Focus</h3>
      <input v-if="showInput" v-focus type="text" placeholder="Conditionally focused input" />
      <button @click="toggleInput">Toggle Input</button>
    </div>
    
    <div class="demo-section">
      <h3>Focus with Options</h3>
      <input v-focus.advanced="{ delay: 1000, select: true }" type="text" value="Focus with select option" />
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      showInput: true
    }
  },
  methods: {
    toggleInput() {
      this.showInput = !this.showInput;
      // Re-show the input after a short delay to demonstrate re-focus
      if (!this.showInput) {
        setTimeout(() => {
          this.showInput = true;
        }, 100);
      }
    }
  },
  directives: {
    focus: {
      mounted(el, binding) {
        // Check if it's the delay modifier
        if (binding.modifiers.delay) {
          setTimeout(() => {
            el.focus();
          }, binding.value || 0);
        } 
        // Check if it's the advanced modifier
        else if (binding.modifiers.advanced) {
          const options = binding.value || {};
          setTimeout(() => {
            el.focus();
            if (options.select) {
              el.select();
            }
          }, options.delay || 0);
        } 
        // Basic focus
        else {
          setTimeout(() => {
            el.focus();
          }, 0);
        }
      },
      updated(el, binding) {
        // Handle updates for advanced cases if needed
        if (binding.modifiers.advanced && binding.value && binding.value.select) {
          setTimeout(() => {
            if (document.activeElement !== el) {
              el.focus();
              el.select();
            }
          }, 0);
        }
      }
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.demo-section {
  margin: 30px 0;
  padding: 20px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  background-color: #f9f9f9;
}

input {
  padding: 10px;
  margin: 10px 0;
  width: 100%;
  box-sizing: border-box;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

button {
  padding: 10px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover {
  background-color: #0056b3;
}

h1 {
  color: #333;
  text-align: center;
}

h3 {
  color: #555;
  margin-bottom: 15px;
}
</style>