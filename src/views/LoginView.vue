<script setup>
import { onMounted, reactive, ref } from 'vue'
import { apiUrl } from '@/config.js'

let form = reactive({
  email: '',
  password: '',
})

let errors = reactive({
  email: null,
  password: null,
  auth: null,
})

const LoginForm = ref(null)
let parsleyForm = null
onMounted(() => {
  parsleyForm = window.$(LoginForm.value).parsley()
})

const submitForm = async () => {
  if (!parsleyForm.validate()) {
    return
  }

  const response = await fetch(apiUrl + '/login', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Accept: 'application/json',
    },
    body: JSON.stringify(form),
  })
  const data = await response.json()
  console.log(data)
  if (!response.ok) {
    if (response.status === 422) {
      errors.email = data.errors.email || null
      errors.password = data.errors.password || null
    } else if (response.status === 401) {
      console.log('amine' + data.message)
      errors.auth = data.message
    }
  }
}
</script>

<template>
  <div class="login-wrapper">
    <div class="login-card">
      <!-- Top Blue Section -->
      <div class="card-header">
        <div class="icon-container">
          <!-- Placeholder for the party popper or logo -->
          <span class="icon">🎉</span>
        </div>
        <!-- Optional profile avatar placeholder -->
        <div class="avatar-container">
          <span class="avatar">👤</span>
        </div>
      </div>

      <!-- Bottom White Section -->
      <div class="card-content">
        <h1 class="title">Welcome Back!</h1>
        <p class="subtitle">
          Please enter your credentials to access your account and manage your expenses.
        </p>

        <!-- Form fields inspired by the split info box -->
        <form
          id="LoginForm"
          class="info-box"
          ref="LoginForm"
          @submit.prevent="submitForm"
          data-parsley-validate
        >
          <div class="input-group">
            <div v-if="errors.auth" class="field-error">
              {{ errors.auth }}
            </div>
            <label>EMAIL</label>
            <div v-if="errors.email" class="field-error">
              {{ errors.email[0] }}
            </div>
            <input
              v-model="form.email"
              type="email"
              data-parsley-type="email"
              placeholder="example@mail.com"
            />
          </div>
          <div class="divider"></div>
          <div class="input-group">
            <label>PASSWORD</label>
            <div v-if="errors.password" class="field-error">
              {{ errors.email[0] }}
            </div>
            <input
              v-model="form.password"
              type="password"
              name="password"
              required
              data-parsley-required-message="Password is required"
              data-parsley-minlength="6"
              data-parsley-minlength-message="Password must be at least 6 characters"
              placeholder="••••••••"
            />
          </div>
        </form>
        <button form="LoginForm" class="primary-button" type="submit">Sign In ➔</button>

        <a href="#" class="action-link">Forgot password?</a>
      </div>
    </div>
  </div>
</template>

<style scoped>
.login-wrapper {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f4f6f8;
  font-family: sans-serif;
  padding: 20px;
}

.login-card {
  background: #ffffff;
  border-radius: 24px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
  overflow: hidden;
  width: 100%;
  max-width: 400px;
  text-align: center;
}

.card-header {
  background-color: #5b95a8; /* the blue from the design */
  padding: 40px 20px 30px;
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.icon-container {
  background: white;
  width: 60px;
  height: 60px;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 28px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.avatar-container {
  background: #c7ae88;
  width: 30px;
  height: 30px;
  border-radius: 50%;
  border: 2px solid white;
  position: absolute;
  bottom: -15px;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 14px;
}

.card-content {
  padding: 40px 30px 30px;
}

.title {
  font-size: 22px;
  font-weight: 700;
  color: #1a202c;
  margin: 0 0 10px;
}

.subtitle {
  font-size: 14px;
  color: #718096;
  line-height: 1.5;
  margin: 0 0 24px;
}

:deep(.parsley-errors-list) {
  color: red;
  font-size: 14px;
}

.field-error{
  color: red;
  font-size: 14px;
}
.info-box {
  background-color: #f7fafc;
  border-radius: 16px;
  padding: 15px 20px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  margin-bottom: 24px;
  text-align: left;
}

.input-group {
  display: flex;
  flex-direction: column;
  flex: 1;
}

.input-group label {
  font-size: 10px;
  font-weight: 700;
  color: #a0aec0;
  text-transform: uppercase;
  margin-bottom: 5px;
}

.input-group input {
  border: none;
  background: transparent;
  width: 100%;
  font-size: 14px;
  font-weight: 600;
  color: #2d3748;
  outline: none;
}

.divider {
  width: 1px;
  background-color: #e2e8f0;
  margin: 0 15px;
}

.primary-button {
  background-color: #5b95a8;
  color: white;
  border: none;
  border-radius: 20px;
  padding: 12px 20px;
  font-size: 14px;
  font-weight: 600;
  width: 100%;
  cursor: pointer;
  transition: opacity 0.2s;
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 8px;
  margin-bottom: 20px;
}

.primary-button:hover {
  opacity: 0.9;
}

.action-link {
  color: #718096;
  text-decoration: none;
  font-size: 14px;
  font-weight: 500;
}

.action-link:hover {
  text-decoration: underline;
}
</style>
