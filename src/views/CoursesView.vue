<script setup>
import { onMounted, ref } from 'vue'
import CourseCard from '../components/CourseCard.vue'
import { apiUrl, apiV } from '@/config.js'

// Simulating an API call to fetch courses
let courses = ref([])
const loading = ref(true)
let getCourses = async () => {
  const response = await fetch(apiUrl + apiV + 'courses', {
    method: 'GET',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
    },
  })

  courses.value = await response.json()
  console.log(courses);
}

onMounted(() => {
  getCourses();
  setTimeout(() => {
    loading.value = false
  }, 800)
})
</script>

<template>
  <div class="w-full bg-[#f5f7fa] py-16 px-6">
    <main>
      <div class="container mx-auto">
        <!-- Page Header -->
        <div class="mb-12 text-center max-w-2xl mx-auto">
          <h1 class="text-4xl font-bold text-gray-800 mb-4">Explore Our Courses</h1>
          <p class="text-gray-500 text-base">
            Browse through our extensive catalog of professional courses. Learn from industry
            experts and take your career to the next level.
          </p>
        </div>

        <!-- Filter/Search Placeholder -->
        <div
          class="mb-10 flex flex-col md:flex-row justify-between items-center gap-4 bg-white p-4 rounded-xl shadow-sm border border-gray-100"
        >
          <div class="flex items-center w-full md:w-1/2 bg-[#f5f7fa] rounded-lg px-4 py-2">
            <span class="text-gray-400 mr-2">🔍</span>
            <input
              type="text"
              placeholder="Search courses..."
              class="bg-transparent border-none outline-none w-full text-sm text-gray-700 placeholder-gray-400"
            />
          </div>
          <div class="flex gap-4 w-full md:w-auto">
            <select
              class="bg-[#f5f7fa] border-none outline-none text-sm text-gray-700 rounded-lg px-4 py-2 w-full md:w-auto cursor-pointer"
            >
              <option value="">All Categories</option>
              <option value="dev">Development</option>
              <option value="design">Design</option>
              <option value="marketing">Marketing</option>
            </select>
          </div>
        </div>

        <!-- Loading State -->
        <div v-if="loading" class="flex justify-center items-center py-20">
          <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
        </div>

        <!-- Courses Grid -->
        <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          <CourseCard v-for="course in courses" :key="course.id" :course="course" />
        </div>
      </div>
    </main>
  </div>
</template>
