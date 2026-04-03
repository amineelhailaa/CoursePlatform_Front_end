<script setup>
import { onMounted, ref } from 'vue'
import { apiUrl, apiV } from '@/config.js'

const stats = ref({
  courses: 0,
  groups: 0,
  students: 0,
})

const token = localStorage.getItem('token') || ''

const loadStats = async () => {
  const response = await fetch(`${apiUrl}${apiV}teacher/courses/groups/participants`, {
    method: 'GET',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
      Authorization: `Bearer ${token}`,
    },
  })

  const data = await response.json()
  const courses = data?.courses || []

  stats.value.courses = courses.length
  stats.value.groups = courses.reduce((count, course) => count + (course.groups?.length || 0), 0)
  stats.value.students = courses.reduce(
    (count, course) =>
      count +
      (course.groups || []).reduce((inner, group) => inner + (group.students?.length || 0), 0),
    0,
  )

  if (!response.ok) {
    stats.value = { courses: 0, groups: 0, students: 0 }
  }
}

onMounted(loadStats)
</script>

<template>
  <div class="w-full bg-[#f5f7fa] min-h-screen py-16 px-6">
    <div class="container mx-auto max-w-6xl">
      <div class="mb-10">
        <h1 class="text-4xl font-bold text-gray-800 mb-3">Teacher Dashboard</h1>
        <p class="text-gray-500">Quick access to your teaching tools and courses.</p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-10">
        <div class="bg-white rounded-2xl border border-gray-100 p-6 shadow-[0_4px_20px_rgba(0,0,0,0.05)]">
          <p class="text-xs uppercase tracking-wide text-gray-400 font-bold mb-2">My Courses</p>
          <p class="text-3xl font-extrabold text-primary">{{ stats.courses }}</p>
        </div>
        <div class="bg-white rounded-2xl border border-gray-100 p-6 shadow-[0_4px_20px_rgba(0,0,0,0.05)]">
          <p class="text-xs uppercase tracking-wide text-gray-400 font-bold mb-2">Groups</p>
          <p class="text-3xl font-extrabold text-primary">{{ stats.groups }}</p>
        </div>
        <div class="bg-white rounded-2xl border border-gray-100 p-6 shadow-[0_4px_20px_rgba(0,0,0,0.05)]">
          <p class="text-xs uppercase tracking-wide text-gray-400 font-bold mb-2">Students</p>
          <p class="text-3xl font-extrabold text-primary">{{ stats.students }}</p>
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <router-link
          to="/teacher/courses/create"
          class="bg-white rounded-2xl border border-gray-100 p-8 shadow-[0_4px_20px_rgba(0,0,0,0.05)] hover:-translate-y-1 transition"
        >
          <p class="text-xl font-bold text-gray-800 mb-2">Create a Course</p>
          <p class="text-gray-500 text-sm">Add a new course with title, description, interest and price.</p>
        </router-link>

        <router-link
          to="/teacher/courses"
          class="bg-white rounded-2xl border border-gray-100 p-8 shadow-[0_4px_20px_rgba(0,0,0,0.05)] hover:-translate-y-1 transition"
        >
          <p class="text-xl font-bold text-gray-800 mb-2">My Courses & Groups</p>
          <p class="text-gray-500 text-sm">View your courses, groups, and enrolled students.</p>
        </router-link>
      </div>
    </div>
  </div>
</template>

