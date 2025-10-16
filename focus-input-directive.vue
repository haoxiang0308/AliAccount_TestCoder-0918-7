<template>
  <div>
    <h2>Vue 自定义指令示例 - 自动聚焦输入框</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-with-delay type="text" placeholder="这个输入框会延迟获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    'focus-with-delay': {
      mounted(el) {
        setTimeout(() => {
          el.focus();
        }, 1000);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 10px;
  border: 2px solid #42b983;
  border-radius: 4px;
}

input:focus {
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}
</style>