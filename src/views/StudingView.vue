<script setup>
import { onMounted, ref } from 'vue'
import { apiUrl, apiV } from '@/config.js'
import { useAuthStore } from '@/stores/auth.js'
import CourseCard from '@/components/CourseCard.vue'

const auth = useAuthStore()
const loading = ref(true)
const errorMessage = ref('')
const enrolledCourses = ref([])
const favoriteCourses = ref([])

const isEnrolledCourse = (courseId) => {
  return enrolledCourses.value.some((course) => Number(course?.id) === Number(courseId))
}

const safeJson = async (response) => {
  try {
    return await response.json()
  } catch {
    return []
  }
}

const getAuthToken = () => {
  const tokenKeys = ['token', 'auth_token', 'access_token', 'jwt']
  for (const key of tokenKeys) {
    const value = localStorage.getItem(key)
    if (value) return value
  }
  return ''
}

const loadStudingData = async () => {
  loading.value = true
  errorMessage.value = ''

  const token = getAuthToken()
  if (!token) {
    errorMessage.value = 'Please login first.'
    loading.value = false
    return
  }

  if (auth.isTeacher) {
    errorMessage.value = 'This page is available for students only.'
    loading.value = false
    return
  }

  const headers = {
    Accept: 'application/json',
    'Content-Type': 'application/json',
    Authorization: `Bearer ${token}`,
  }

  const userId = auth.user?.id || JSON.parse(localStorage.getItem('auth_user') || '{}')?.id

  try {
    const [favoritesResponse, coursesResponse] = await Promise.all([
      fetch(`${apiUrl}${apiV}courses/favorites`, { method: 'GET', headers }),
      fetch(`${apiUrl}${apiV}courses`, { method: 'GET', headers }),
    ])

    const favoritesData = await safeJson(favoritesResponse)
    const coursesData = await safeJson(coursesResponse)
    console.log(favoritesResponse)
    favoriteCourses.value = Array.isArray(favoritesData) ? favoritesData : []

    const allCourses = Array.isArray(coursesData) ? coursesData : []
    enrolledCourses.value = allCourses.filter((course) => {
      if (course?.is_enrolled || course?.joined) return true
      if (!Array.isArray(course?.students)) return false
      return course.students.some((student) => Number(student?.id) === Number(userId))
    })
  } catch (error) {
    errorMessage.value = 'Could not load your courses right now.'
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadStudingData()
})
</script>

<template>
  <section class="min-h-screen bg-[#f5f7fa] px-6 py-14">
    <div class="container mx-auto">
      <div class="mb-10 text-center max-w-2xl mx-auto">
        <h1 class="text-4xl font-bold text-gray-800 mb-3">My Studing Space</h1>
        <p class="text-gray-500 text-base">Your enrolled courses and favorites in one place.</p>
      </div>

      <div v-if="loading" class="flex justify-center items-center py-20">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
      </div>

      <div
        v-else-if="errorMessage"
        class="mx-auto max-w-xl rounded-xl border border-gray-200 bg-white p-8 text-center shadow-[0_4px_20px_rgba(0,0,0,0.05)]"
      >
        <p class="mb-4 font-semibold text-gray-700">{{ errorMessage }}</p>
        <button
          class="rounded bg-primary px-5 py-2.5 text-sm font-semibold text-white transition hover:bg-opacity-90"
          @click="loadStudingData"
        >
          Try Again
        </button>
      </div>

      <template v-else>
        <div class="mb-14">
          <div class="mb-5 flex items-center justify-between">
            <h2 class="text-2xl font-bold text-gray-800">Enrolled Courses</h2>
            <span class="rounded-full bg-white px-4 py-1 text-sm font-semibold text-primary shadow-sm">
              {{ enrolledCourses.length }}
            </span>
          </div>

          <div v-if="enrolledCourses.length" class="grid grid-cols-1 gap-8 md:grid-cols-2 lg:grid-cols-3">
            <CourseCard
              v-for="course in enrolledCourses"
              :key="`enrolled-${course.id}`"
              :course="course"
              cta-label="Enter my group"
            />
          </div>
          <div
            v-else
            class="rounded-xl border border-dashed border-gray-300 bg-white p-8 text-center text-sm text-gray-500"
          >
            You are not enrolled in any courses yet.
          </div>
        </div>

        <div>
          <div class="mb-5 flex items-center justify-between">
            <h2 class="text-2xl font-bold text-gray-800">Favorite Courses</h2>
            <span class="rounded-full bg-white px-4 py-1 text-sm font-semibold text-primary shadow-sm">
              {{ favoriteCourses.length }}
            </span>
          </div>

          <div v-if="favoriteCourses.length" class="grid grid-cols-1 gap-8 md:grid-cols-2 lg:grid-cols-3">
            <CourseCard
              v-for="course in favoriteCourses"
              :key="`favorite-${course.id}`"
              :course="course"
              :cta-label="isEnrolledCourse(course.id) ? 'Enter my group' : 'Enroll'"
            />
          </div>
          <div
            v-else
            class="rounded-xl border border-dashed border-gray-300 bg-white p-8 text-center text-sm text-gray-500"
          >
            No favorite courses yet.
          </div>
        </div>
      </template>
    </div>
  </section>
</template>

