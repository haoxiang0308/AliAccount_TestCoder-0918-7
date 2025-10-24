<template>
  <div class="login-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          required 
          placeholder="Введите ваш email"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          placeholder="Введите ваш пароль"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="!isValid" class="login-button">
          Войти
        </button>
      </div>
      
      <div v-if="errorMessage" class="error-message">
        {{ errorMessage }}
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      errorMessage: ''
    }
  },
  computed: {
    isValid() {
      // Проверяем, что email и пароль заполнены
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return emailRegex.test(this.email) && this.password.length >= 6
    }
  },
  methods: {
    async handleSubmit() {
      // Очищаем предыдущие ошибки
      this.errorMessage = ''
      
      // Проверяем валидность данных
      if (!this.isValid) {
        this.errorMessage = 'Пожалуйста, введите корректный email и пароль (не менее 6 символов)'
        return
      }
      
      try {
        // Здесь должна быть логика аутентификации
        // Например, вызов API для проверки данных пользователя
        console.log('Попытка входа с данными:', { email: this.email, password: this.password })
        
        // Имитация аутентификации
        await this.simulateLogin()
        
        // Успешный вход
        alert('Успешный вход!')
        // Здесь можно выполнить перенаправление или установить токен аутентификации
        
      } catch (error) {
        this.errorMessage = 'Ошибка входа. Пожалуйста, проверьте свои данные.'
      }
    },
    
    simulateLogin() {
      // Имитация асинхронного запроса
      return new Promise((resolve, reject) => {
        setTimeout(() => {
          // В реальном приложении здесь будет проверка с сервером
          if (this.email === 'user@example.com' && this.password === 'password') {
            resolve()
          } else {
            reject(new Error('Invalid credentials'))
          }
        }, 1000)
      })
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #333;
}

input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.login-button {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.2s;
}

.login-button:hover:not(:disabled) {
  background-color: #0069d9;
}

.login-button:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.error-message {
  color: #dc3545;
  text-align: center;
  margin-top: 1rem;
  padding: 0.5rem;
  background-color: #f8d7da;
  border: 1px solid #f5c6cb;
  border-radius: 4px;
}
</style>