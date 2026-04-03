<script setup>
import { onMounted, reactive, ref } from 'vue'
import { apiUrl, apiV } from '@/config.js'
import router from '@/router/index.js'


const roles = ['teacher', 'student']
let interestOptions = ref([])
const interests = async () => {
  const response = await fetch(apiUrl + apiV + 'interests', {
    method: 'GET',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
    },
  })
  const data = await response.json()
  console.log(data[0], 'amine')
  interestOptions.value = data
  console.log(interestOptions)
}



let registerForm = reactive({
  name: null,
  email: null,
  password: null,
  password_confirmation: null,
  role: null,
  interest_ids: [],
})

onMounted(()=>{
  window.$('#RegisterForm').parsley(); //works
})

let submitForm = async () => {
  console.log(JSON.stringify(registerForm))
  const payload = {...registerForm};
  if(payload.interest_ids == null || payload.interest_ids?.length===0){
      delete payload.interest_ids;
  }
  const response = await fetch(apiUrl + '/register', {
    method: 'POST',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(payload),
  })
  const data = await response.json()

  if (response.ok) {
    console.log('register success')
    await router.push('/login');
  } else {
    console.log(data)
  }
}

onMounted(() => {
  interests()
})
</script>

<template>
  <section class="min-h-screen bg-brand-light px-4 py-10 sm:px-6 lg:py-14">
    <div class="mx-auto w-full max-w-2xl">
      <div class="overflow-hidden rounded-3xl bg-white shadow-[0_10px_30px_rgba(0,0,0,0.05)]">
        <div class="relative flex flex-col items-center bg-primary px-6 pb-8 pt-10">
          <div
            class="mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-white text-2xl shadow"
          >
            🎓
          </div>
          <div
            class="absolute -bottom-4 flex h-8 w-8 items-center justify-center rounded-full border-2 border-white bg-[#c7ae88] text-sm"
          >
            ✨
          </div>
        </div>

        <div class="px-5 pb-8 pt-10 sm:px-8">
          <h1 class="text-center text-2xl font-bold text-brand-dark">Create Account</h1>
          <p class="mx-auto mt-2 max-w-xl text-center text-sm text-slate-500">
            Join EduLearn to enroll in courses, track your progress, and start learning today.
          </p>

          <form
            @submit.prevent="submitForm()"
            id="RegisterForm"
            class="mt-6 space-y-4"
            data-parsley-validate
          >
            <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
              <label
                for="name"
                class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                >Full Name</label
              >
              <input
                v-model="registerForm.name"
                id="name"
                name="name"
                type="text"
                class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-primary"
                placeholder="Your full name"
                required
                data-parsley-required-message="Name is required"
                data-parsley-maxlength="50"
                data-parsley-maxlength-message="Name must be at most 50 characters"
              />
            </div>

            <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
              <label
                for="email"
                class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                >Email</label
              >
              <input
                v-model="registerForm.email"
                id="email"
                name="email"
                type="email"
                class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-primary"
                placeholder="example@mail.com"
                required
                data-parsley-type="email"
                data-parsley-required-message="Email is required"
                data-parsley-type-message="Please enter a valid email"
              />
            </div>

            <div class="grid grid-cols-1 gap-4 md:grid-cols-2">
              <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
                <label
                  for="password"
                  class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                  >Password</label
                >
                <input
                  v-model="registerForm.password"
                  id="password"
                  name="password"
                  type="password"
                  class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-primary"
                  placeholder="Minimum 8 characters"
                  required
                  data-parsley-required-message="Password is required"
                  data-parsley-minlength="8"
                  data-parsley-minlength-message="Password must be at least 8 characters"
                />
              </div>

              <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
                <label
                  for="password_confirmation"
                  class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                  >Confirm Password</label
                >
                <input
                  v-model="registerForm.password_confirmation"
                  id="password_confirmation"
                  name="password_confirmation"
                  type="password"
                  class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-primary"
                  placeholder="Repeat password"
                  required
                  data-parsley-required-message="Password confirmation is required"
                  data-parsley-equalto="#password"
                  data-parsley-equalto-message="Passwords do not match"
                />
              </div>
            </div>

            <div class="grid grid-cols-1 gap-4 md:grid-cols-2">
              <div class="rounded-2xl bg-slate-50 p-4 sm:p-5">
                <label
                  for="role"
                  class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                  >Role</label
                >
                <select
                  v-model="registerForm.role"
                  id="role"
                  name="role"
                  class="w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 outline-none transition focus:border-primary"
                  data-parsley-pattern="^(teacher|student)?$"
                  data-parsley-pattern-message="Role must be teacher or student"
                >
                  <option value="">Choose role (optional)</option>
                  <option v-for="role in roles" :key="role" :value="role">
                    {{ role }}
                  </option>
                </select>
              </div>

              <div class="rounded-2xl bg-slate-50 p-4 sm:p-5 flex flex-col">
                <label
                  for="interest_ids"
                  class="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-400"
                  >Interests</label
                >

                <label v-for="interest in interestOptions"
                  ><input
                    v-model="registerForm.interest_ids"
                    type="checkbox"
                    name="interests[]"
                    :value="interest.id"
                  />
                  {{ interest.name }}</label
                >
              </div>
            </div>
          </form>

          <button
            form="RegisterForm"
            type="submit"
            class="mt-6 flex w-full items-center justify-center gap-2 rounded-full bg-primary px-5 py-3 text-sm font-semibold text-white transition hover:opacity-90"
          >
            Create Account <span class="text-base leading-none">→</span>
          </button>

          <p class="mt-5 text-center text-sm text-slate-500">
            Already have an account?
            <RouterLink to="/login" class="font-semibold text-primary hover:opacity-90"
              >Sign in</RouterLink
            >
          </p>
        </div>
      </div>
    </div>
  </section>
</template>
