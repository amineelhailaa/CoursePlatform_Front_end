<script setup>
import { computed } from 'vue'
import { RouterLink, RouterView, useRoute } from 'vue-router'
import { createPinia } from 'pinia';
import { storeToRefs } from 'pinia';
import { useAuthStore } from '@/stores/auth.js'
const auth = useAuthStore()

const route = useRoute()
const showShell = computed(() => route.path !== '/login')

const linkClass = (path) => [
  'transition',
  route.path === path ? 'text-primary' : 'hover:text-primary text-gray-600',
]
</script>

<template>
  <div class="min-h-screen flex flex-col bg-brand-light font-sans text-brand-dark">
    <header v-if="showShell" class="w-full border-b border-gray-100 bg-white">
      <div class="container mx-auto flex items-center justify-between py-4 px-6">
        <RouterLink to="/" class="flex items-center gap-2">
          <div
            class="w-8 h-8 rounded bg-primary flex items-center justify-center text-white font-bold text-xl"
          >
            🎓
          </div>
          <span class="text-xl font-bold text-gray-800">EduLearn</span>
        </RouterLink>

        <nav class="hidden md:flex items-center gap-8 text-sm font-medium">
          <RouterLink to="/" :class="linkClass('/')">Home</RouterLink>
          <RouterLink to="/courses" :class="linkClass('/courses')">Courses</RouterLink>
          <RouterLink v-if="auth.isLogged && !auth.isTeacher" to="/studing" :class="linkClass('/studing')">
            Studing
          </RouterLink>


            <RouterLink v-if="auth.isTeacher" to="/teacher" :class="linkClass('/teacher')">Teacher</RouterLink>
            <RouterLink v-if="auth.isTeacher" to="/teacher/courses" :class="linkClass('/teacher/courses')"
            >My Courses</RouterLink>


          <RouterLink to="/about" :class="linkClass('/about')">About</RouterLink>
          <RouterLink to="/faq" :class="linkClass('/faq')">FAQ</RouterLink>
          <RouterLink to="/contact" :class="linkClass('/contact')">Contact</RouterLink>
        </nav>
        <div v-if="auth.isLogged">
          <RouterLink @click="auth.logout()"
            to="/login"
            class="bg-primary hover:bg-opacity-90 text-white px-5 py-2.5 rounded text-sm font-semibold transition flex items-center gap-2 shadow-sm"
          >
            Logout <span class="text-base leading-none">→</span>
          </RouterLink>
        </div>
        <div v-else >
          <RouterLink
            to="/login"
            class="bg-primary hover:bg-opacity-90 text-white px-5 py-2.5 rounded text-sm font-semibold transition flex items-center gap-2 shadow-sm"
          >
            Login <span class="text-base leading-none">→</span>
          </RouterLink>
        </div>
      </div>
    </header>

    <main class="flex-1">
      <RouterView />
    </main>

    <footer v-if="showShell" class="border-t border-gray-100 bg-white">
      <div
        class="container mx-auto px-6 py-8 flex flex-col md:flex-row items-center justify-between gap-4 text-sm text-gray-500"
      >
        <p>© 2026 EduLearn. All rights reserved.</p>
        <div class="flex items-center gap-4">
          <RouterLink to="/about" class="hover:text-primary transition">About</RouterLink>
          <RouterLink to="/faq" class="hover:text-primary transition">FAQ</RouterLink>
          <RouterLink to="/contact" class="hover:text-primary transition">Contact</RouterLink>
        </div>
      </div>
    </footer>
  </div>
</template>
