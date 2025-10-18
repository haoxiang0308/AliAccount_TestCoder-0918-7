<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
    <br><br>
    <input v-focus-delay="2000" type="text" placeholder="This input will be focused after 2 seconds" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      // 在绑定元素的父组件被挂载后调用
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    focusDelay: {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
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