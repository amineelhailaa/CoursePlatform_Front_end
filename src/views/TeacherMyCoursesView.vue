<script setup>
import { onMounted, ref } from 'vue'
import { apiUrl, apiV } from '@/config.js'

const token = localStorage.getItem('token') || ''
const courses = ref([])

const loadTeacherCourses = async () => {
  const response = await fetch(`${apiUrl}${apiV}teacher/courses/groups/participants`, {
    method: 'GET',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
      Authorization: `Bearer ${token}`,
    },
  })

  const data = await response.json()
  courses.value = data?.courses || []

  if (!response.ok) {
    courses.value = []
  }
}

onMounted(loadTeacherCourses)
</script>

<template>
  <div class="w-full bg-[#f5f7fa] min-h-screen py-16 px-6">
    <div class="container mx-auto max-w-6xl">
      <div class="mb-10">
        <h1 class="text-4xl font-bold text-gray-800 mb-3">My Courses</h1>
        <p class="text-gray-500">Each course contains groups, and each group contains students.</p>
      </div>

      <div v-if="!courses.length" class="bg-white rounded-2xl border border-gray-100 p-8 text-gray-500">
        No courses found.
      </div>

      <div v-else class="space-y-6">
        <div
          v-for="course in courses"
          :key="course.id"
          class="bg-white rounded-2xl border border-gray-100 p-6 shadow-[0_4px_20px_rgba(0,0,0,0.05)]"
        >
          <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-2 mb-4">
            <h2 class="text-2xl font-bold text-gray-800">{{ course.name }}</h2>
            <span class="text-sm font-semibold text-primary">{{ course.groups?.length || 0 }} groups</span>
          </div>

          <details class="bg-[#f7fafc] rounded-xl px-4 py-3">
            <summary class="cursor-pointer font-semibold text-gray-700">Show Groups</summary>

            <div class="mt-4 space-y-3">
              <details
                v-for="group in course.groups || []"
                :key="group.id"
                class="bg-white rounded-lg border border-gray-100 px-4 py-3"
              >
                <summary class="cursor-pointer text-sm font-semibold text-gray-700">
                  Group #{{ group.id }} ({{ group.students?.length || 0 }} students)
                </summary>

                <ul class="mt-3 space-y-2">
                  <li
                    v-for="student in group.students || []"
                    :key="student.id"
                    class="text-sm text-gray-600 bg-[#f5f7fa] rounded px-3 py-2"
                  >
                    {{ student.name }} - {{ student.email }}
                  </li>
                </ul>
              </details>
            </div>
          </details>
        </div>
      </div>
    </div>
  </div>
</template>

