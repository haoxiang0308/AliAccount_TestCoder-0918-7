<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be automatically focused" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after a 1 second delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    'focus-delay': {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    }
  }
}
</script>

<style>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}
</style>