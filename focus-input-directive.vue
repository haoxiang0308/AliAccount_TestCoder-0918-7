<template>
  <div class="container">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="focus-input"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有自动聚焦" 
      class="normal-input"
    />
    <br><br>
    <input 
      v-focus.lazy 
      type="text" 
      placeholder="使用修饰符延迟聚焦的输入框" 
      class="delayed-focus-input"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到DOM中时...
      mounted(el, binding) {
        // 聚焦元素
        if (binding.modifiers.lazy) {
          // 如果使用了.lazy修饰符，则延迟聚焦
          setTimeout(() => {
            el.focus();
          }, 500);
        } else {
          // 立即聚焦
          el.focus();
        }
      },
      // 指令更新时
      updated(el, binding) {
        if (binding.value !== binding.oldValue) {
          // 根据绑定的值决定是否聚焦
          if (binding.value) {
            el.focus();
          }
        }
      }
    }
  },
  data() {
    return {
      inputValue: ''
    };
  }
};
</script>

<style scoped>
.container {
  padding: 20px;
  font-family: Arial, sans-serif;
}

.focus-input, .normal-input, .delayed-focus-input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  width: 300px;
}

.focus-input:focus, .delayed-focus-input:focus {
  border-color: #42b983;
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}
</style>