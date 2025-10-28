<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="这个输入框在组件挂载3秒后获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirective',
  directives: {
    // 全局聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令
    focusOnDemand: {
      mounted(el) {
        setTimeout(() => {
          el.focus();
        }, 3000);
      }
    }
  },
  mounted() {
    // 组件挂载后，手动触发第二个输入框的聚焦
    console.log('FocusDirective 组件已挂载');
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>