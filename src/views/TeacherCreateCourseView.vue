<script setup>
import { onMounted, reactive, ref } from 'vue'
import { apiUrl, apiV } from '@/config.js'

const token = localStorage.getItem('token') || ''

const interests = ref([])
const message = ref('')

const form = reactive({
  name: '',
  description: '',
  interest_id: '',
  price: '',
})

const loadInterests = async () => {
  const response = await fetch(`${apiUrl}${apiV}interests`, {
    method: 'GET',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
    },
  })

  interests.value = await response.json()
}

const submitCourse = async () => {
  const payload = {
    name: form.name,
    description: form.description,
    interest_id: form.interest_id ? Number(form.interest_id) : null,
    price: form.price === '' ? 0 : Number(form.price),
  }

  const response = await fetch(`${apiUrl}${apiV}courses`, {
    method: 'POST',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
      Authorization: `Bearer ${token}`,
    },
    body: JSON.stringify(payload),
  })

  const data = await response.json()
  message.value = data?.message || 'Course created.'
console.log(message.value);
  if (response.ok) {
    form.name = ''
    form.description = ''
    form.interest_id = ''
    form.price = ''
  }
}

onMounted(loadInterests)
</script>

<template>
  <div class="w-full bg-[#f5f7fa] min-h-screen py-16 px-6">
    <div class="container mx-auto max-w-3xl">
      <div class="mb-10">
        <h1 class="text-4xl font-bold text-gray-800 mb-3">Create Course</h1>
        <p class="text-gray-500">Fill the form and publish a new course.</p>
      </div>

      <div class="bg-white rounded-2xl border border-gray-100 p-8 shadow-[0_4px_20px_rgba(0,0,0,0.05)]">
        <form @submit.prevent="submitCourse" class="space-y-5">
          <div>
            <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Course Name</label>
            <input
              v-model="form.name"
              type="text"
              class="w-full bg-[#f7fafc] rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none"
              placeholder="Laravel API"
            />
          </div>

          <div>
            <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Description</label>
            <textarea
              v-model="form.description"
              rows="4"
              class="w-full bg-[#f7fafc] rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none resize-none"
              placeholder="Course details"
            ></textarea>
          </div>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Interest</label>
              <select
                v-model="form.interest_id"
                class="w-full bg-[#f7fafc] rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none"
              >
                <option value="">Select interest</option>
                <option v-for="interest in interests" :key="interest.id" :value="interest.id">
                  {{ interest.name }}
                </option>
              </select>
            </div>

            <div>
              <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Price</label>
              <input
                v-model="form.price"
                type="number"
                class="w-full bg-[#f7fafc] rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none"
                placeholder="300"
              />
            </div>
          </div>

          <button
            type="submit"
            class="w-full bg-primary hover:bg-opacity-90 text-white px-6 py-3 rounded-xl text-sm font-semibold transition"
          >
            Create Course
          </button>
        </form>

        <p v-if="message" class="mt-4 text-sm font-semibold text-primary">{{ message }}</p>
      </div>
    </div>
  </div>
</template>

