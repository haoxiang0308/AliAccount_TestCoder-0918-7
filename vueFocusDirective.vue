<template>
  <div class="container">
    <h2>Vue 自定义聚焦指令示例</h2>
    
    <div class="example-section">
      <h3>基础聚焦指令</h3>
      <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    </div>
    
    <div class="example-section">
      <h3>带延迟的聚焦指令</h3>
      <input v-focus-delay="500" type="text" placeholder="500ms后获得焦点" />
    </div>
    
    <div class="example-section">
      <h3>条件聚焦指令</h3>
      <label>
        <input type="checkbox" v-model="shouldFocus" /> 启用聚焦
      </label>
      <input v-focus-if="shouldFocus" type="text" placeholder="根据条件获得焦点" />
    </div>
    
    <div class="example-section">
      <h3>带选项的聚焦指令</h3>
      <input v-advanced-focus="{ delay: 1000, select: true }" type="text" placeholder="1秒后聚焦并选中所有文本" value="示例文本"/>
    </div>
    
    <div class="example-section">
      <h3>普通输入框 (无指令)</h3>
      <input type="text" placeholder="这个输入框没有聚焦指令" />
    </div>
  </div>
</template>

<script>
export default {
  name: 'VueFocusDirective',
  data() {
    return {
      shouldFocus: true
    }
  },
  directives: {
    // 基础聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    
    // 带延迟的聚焦指令
    focusDelay: {
      mounted(el, binding) {
        const delay = binding.value || 0;
        setTimeout(() => {
          el.focus();
        }, delay);
      }
    },
    
    // 条件聚焦指令
    focusIf: {
      mounted(el, binding) {
        if (binding.value) {
          el.focus();
        }
      },
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    },
    
    // 高级聚焦指令 (带选项)
    advancedFocus: {
      mounted(el, binding) {
        const options = binding.value || {};
        const delay = options.delay || 0;
        const select = options.select || false;
        
        setTimeout(() => {
          el.focus();
          if (select) {
            el.select();
          }
        }, delay);
      }
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  font-family: Arial, sans-serif;
  max-width: 600px;
  margin: 0 auto;
}

.example-section {
  margin-bottom: 30px;
  padding: 15px;
  border: 1px solid #e0e0e0;
  border-radius: 5px;
  background-color: #f9f9f9;
}

h2 {
  text-align: center;
  color: #333;
  margin-bottom: 30px;
}

h3 {
  margin-top: 0;
  color: #555;
}

input {
  padding: 10px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
  width: 100%;
  max-width: 300px;
  box-sizing: border-box;
}

input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}
</style>