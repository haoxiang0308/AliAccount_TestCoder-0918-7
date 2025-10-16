<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有聚焦指令" />
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只在第一次渲染时聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 全局聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 只在第一次渲染时聚焦的指令
    focusOnce: {
      mounted(el, binding) {
        // 只在第一次渲染时聚焦
        if (!binding.instance._focusOnceInitialized) {
          el.focus();
          binding.instance._focusOnceInitialized = true;
        }
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>