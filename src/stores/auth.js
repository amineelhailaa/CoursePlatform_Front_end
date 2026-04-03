import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { apiUrl } from '@/config.js'
import axios from 'axios'
import { addWhitespaceAroundMathOperators } from 'tailwindcss/src/util/math-operators.ts'

export const useAuthStore = defineStore('auth', () => {
  const token = ref(localStorage.getItem('token') || null)
  const user = ref(JSON.parse(localStorage.getItem('auth_user')) || null)
  const isLogged = computed(() => !!token.value)
  const isTeacher = computed(() => user.value?.role === 'teacher')


  if (token.value) {
    axios.defaults.headers.common['Authorization'] = `Bearer ${token.value}`
  }


  //axious load auth token in header :
  async function login(credentials) {
    try {
      let { data } = await axios.post(apiUrl + '/login', credentials)

      token.value = data?.token || data?.access_token || null
      user.value = data?.user || null
      if (token.value) {
        localStorage.setItem('token', token.value)
        localStorage.setItem('token_type', data?.token_type || 'bearer')
      }

      if (user.value) {
        localStorage.setItem('auth_user', JSON.stringify(user.value))
      }
      axios.defaults.headers.common['Authorization'] = `Bearer ${token.value}`

      return {
        ok: true,
        data,
      }
    } catch (error) {
      return {
        ok: false,
        message: error.response.data?.message || 'Login failed',
        errors: error.response.data.errors || {},
      }
    }
  }

  function logout() {
    token.value = null
    user.value = null
    localStorage.removeItem('token')
    localStorage.removeItem('auth_user')
    delete axios.defaults.headers.common['Authorization']
  }

  async function fetchUser() {
    try {
      const { data } = await axios.get(apiUrl + '/me')
      user.value = data
      localStorage.setItem('auth_user', JSON.stringify(data))
    } catch (error) {
      if (error.response?.status === 401) logout()
    }
  }


  async function updateProfile(formData) {
    try {
      const { data } = await axios.put(apiUrl + '/me', formData)
      // Update the local state so the navbar/sidebar update immediately
      user.value = data.user
      localStorage.setItem('auth_user', JSON.stringify(data.user))

      return { ok: true }
    } catch (error) {
      return {
        ok: false,
        errors: error.response?.data?.errors || { message: 'Update failed' },
      }
    }
  }

  return {
    token,
    user,
    isLogged,
    isTeacher,
    login,
    logout,
    fetchUser,
    updateProfile
  }
})
