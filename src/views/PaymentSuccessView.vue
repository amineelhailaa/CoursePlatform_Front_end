<script setup>
import { onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import { apiUrl, apiV } from '@/config.js'

const route = useRoute()
const loading = ref(true)
const error = ref('')
const message = ref('Confirming your payment...')

const confirmPayment = async () => {
  const sessionId = route.query.session_id

  if (!sessionId) {
    loading.value = false
    error.value = 'Missing payment session id.'
    return
  }

  try {
    const response = await fetch(
      `${apiUrl}${apiV}payments/success?session_id=${encodeURIComponent(sessionId)}`,
      {
        method: 'GET',
        headers: {
          Accept: 'application/json',
          'Content-Type': 'application/json',
        },
      },
    )

    const data = await response.json()

    if (!response.ok) {
      error.value = data?.message || 'Payment confirmation failed.'
      return
    }

    message.value = data?.message || 'Payment confirmed successfully.'
  } catch {
    error.value = 'Something went wrong while confirming payment.'
  } finally {
    loading.value = false
  }
}

onMounted(confirmPayment)
</script>

<template>
  <div class="w-full bg-[#f5f7fa] min-h-screen py-16 px-6">
    <div class="container mx-auto max-w-3xl">
      <div class="bg-white p-10 rounded-2xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 text-center">
        <div class="w-16 h-16 mx-auto mb-6 rounded-full bg-brand-light text-primary flex items-center justify-center text-2xl font-bold">
          OK
        </div>

        <h1 class="text-3xl font-bold text-gray-800 mb-4">Payment Success</h1>

        <p v-if="loading" class="text-gray-500 mb-8">Please wait, we are confirming your payment.</p>
        <p v-else-if="error" class="text-red-500 mb-8">{{ error }}</p>
        <p v-else class="text-gray-600 mb-8">{{ message }}</p>

        <div class="flex flex-col sm:flex-row gap-3 justify-center">
          <router-link
            to="/courses"
            class="bg-primary hover:bg-opacity-90 text-white px-6 py-3 rounded-xl text-sm font-semibold transition"
          >
            Back to Courses
          </router-link>
          <router-link
            to="/"
            class="bg-brand-light text-primary hover:bg-[#e8edf1] px-6 py-3 rounded-xl text-sm font-semibold transition"
          >
            Go Home
          </router-link>
        </div>
      </div>
    </div>
  </div>
</template>

