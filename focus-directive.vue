<template>
  <div>
    <input v-focus type="text" placeholder="输入框将自动聚焦">
  </div>
</template>

<script>
export default {
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  font-size: 14px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>
