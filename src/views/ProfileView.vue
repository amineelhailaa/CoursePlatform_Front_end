<script setup>
import { ref } from 'vue'
import { useAuthStore } from '@/stores/auth'

const auth = useAuthStore()

const form = ref({
  name: auth.user?.name || '',
  email: auth.user?.email || '',
  current_password: '',
  password: '',
  password_confirmation: '',
})

const errors = ref({})
const isLoading = ref(false)
const successMessage = ref('')

const updateProfile = async () => {
  isLoading.value = true
  errors.value = {}
  successMessage.value = ''

  const result = await auth.updateProfile(form.value)

  if (result.ok) {
    successMessage.value = 'Profile updated successfully!'
    form.value.current_password = ''
    form.value.password = ''
    form.value.password_confirmation = ''
  } else {
    errors.value = result.errors || { general: ['Something went wrong.'] }
  }

  isLoading.value = false
}
</script>

<template>
  <section class="min-h-screen bg-[#f4f6f8] px-4 py-10 sm:px-6 lg:py-14">
    <div class="mx-auto w-full max-w-2xl">
      <div class="overflow-hidden rounded-3xl bg-white shadow-[0_10px_30px_rgba(0,0,0,0.05)]">
        <div class="relative flex flex-col items-center bg-[#5b95a8] px-6 pb-8 pt-10">
          <div class="mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-white text-2xl shadow">
            👤
          </div>
          <div
            class="absolute -bottom-4 flex h-8 w-8 items-center justify-center rounded-full border-2 border-white bg-[#c7ae88] text-sm"
          >
            ✨
          </div>
        </div>

        <div class="px-5 pb-8 pt-10 sm:px-8">
          <h1 class="text-center text-2xl font-bold text-[#1a202c]">Update Profile</h1>
          <p class="mx-auto mt-2 max-w-xl text-center text-sm text-slate-500">
            Keep your account details up to date.
          </p>

          <form @submit.prevent="updateProfile" class="mt-6 space-y-4">
            <div v-if="successMessage" class="rounded-xl bg-green-50 px-4 py-3 text-sm text-green-700">
              {{ successMessage }}
            </div>

            <div v-if="errors.general" class="rounded-xl bg-red-50 px-4 py-3 text-sm text-red-600">
              {{ Array.isArray(errors.general) ? errors.general[0] : errors.general }}
            </div>

            <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
              <label for="name" class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400">
                Full Name
              </label>
              <input
                id="name"
                v-model="form.name"
                type="text"
                class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-[#5b95a8]"
                placeholder="Your full name"
              />
              <p v-if="errors.name" class="mt-1 text-xs text-red-600">{{ errors.name[0] }}</p>
            </div>

            <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
              <label for="email" class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400">
                Email
              </label>
              <input
                id="email"
                v-model="form.email"
                type="email"
                class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-[#5b95a8]"
                placeholder="example@mail.com"
              />
              <p v-if="errors.email" class="mt-1 text-xs text-red-600">{{ errors.email[0] }}</p>
            </div>

            <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
              <label
                for="current_password"
                class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
              >
                Current Password
              </label>
              <input
                id="current_password"
                v-model="form.current_password"
                type="password"
                class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-[#5b95a8]"
                placeholder="Required to save changes"
              />
              <p v-if="errors.current_password" class="mt-1 text-xs text-red-600">
                {{ errors.current_password[0] }}
              </p>
            </div>

            <div class="grid grid-cols-1 gap-4 md:grid-cols-2">
              <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
                <label for="password" class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400">
                  New Password
                </label>
                <input
                  id="password"
                  v-model="form.password"
                  type="password"
                  class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-[#5b95a8]"
                  placeholder="Leave empty if unchanged"
                />
                <p v-if="errors.password" class="mt-1 text-xs text-red-600">{{ errors.password[0] }}</p>
              </div>

              <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
                <label
                  for="password_confirmation"
                  class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                >
                  Confirm Password
                </label>
                <input
                  id="password_confirmation"
                  v-model="form.password_confirmation"
                  type="password"
                  class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-[#5b95a8]"
                  placeholder="Repeat new password"
                />
                <p v-if="errors.password_confirmation" class="mt-1 text-xs text-red-600">
                  {{ errors.password_confirmation[0] }}
                </p>
              </div>
            </div>

            <button
              type="submit"
              :disabled="isLoading"
              class="mt-2 flex w-full items-center justify-center gap-2 rounded-full bg-[#5b95a8] px-5 py-3 text-sm font-semibold text-white transition hover:opacity-90 disabled:cursor-not-allowed disabled:opacity-60"
            >
              {{ isLoading ? 'Updating...' : 'Save Changes' }}
            </button>
          </form>
        </div>
      </div>
    </div>
  </section>
</template>

<style scoped></style>
