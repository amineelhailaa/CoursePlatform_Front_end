<script setup>
import { onMounted, ref, watch } from 'vue'
import { apiUrl, apiV } from '@/config.js'
import { useAuthStore } from '@/stores/auth'
import axios from 'axios'

const props = defineProps({
  id: {
    type: [String, Number],
    required: true,
  },
})

const course = ref(null)
const loading = ref(false)
const errorMessage = ref('')
const enrollLoading = ref(false)
const enrollMessage = ref('')
const enrollError = ref('')
const wishlistLoading = ref(false)
const wishlistMessage = ref('')
const wishlistError = ref('')
const isFavorite = ref(false)
let requestId = 0
const auth = useAuthStore()

const safeJson = async (response) => {
  try {
    return await response.json()
  } catch {
    return {}
  }
}

const getAuthToken = () => {
  const tokenKeys = ['token', 'auth_token', 'access_token', 'jwt']

  for (const key of tokenKeys) {
    const raw = localStorage.getItem(key)
    if (!raw) continue

    if (raw.startsWith('{')) {
      try {
        const parsed = JSON.parse(raw)
        if (typeof parsed?.token === 'string' && parsed.token) return parsed.token
      } catch {
        // Ignore malformed JSON and try next key.
      }
    }

    return raw
  }

  return ''
}

const loadFavoriteStatus = async (courseId, currentRequestId = requestId) => {
  const token = auth.token || getAuthToken()

  if (!token) {
    if (currentRequestId === requestId) isFavorite.value = false
    return
  }

  try {
    const { data } = await axios.get(`${apiUrl}${apiV}courses/${courseId}/favorites`, {
      headers: {
        Authorization: `Bearer ${token}`,
        Accept: 'application/json',
      },
    })

    if (currentRequestId !== requestId) return

    if (typeof data?.is_favorite === 'boolean') {
      isFavorite.value = data.is_favorite
      return
    }

    if (typeof data?.favorited === 'boolean') {
      isFavorite.value = data.favorited
      return
    }

    if (Array.isArray(data)) {
      isFavorite.value = data.some((item) => {
        const itemId = item?.id ?? item?.course_id ?? item?.cours_id
        return Number(itemId) === Number(courseId)
      })
      return
    }

    isFavorite.value = !!data
  } catch {
    if (currentRequestId === requestId) isFavorite.value = false
  }
}

const loadCourse = async () => {
  const currentRequestId = ++requestId
  loading.value = true
  errorMessage.value = ''
  course.value = null

  try {
    const response = await fetch(`${apiUrl}${apiV}courses/${props.id}`, {
      method: 'GET',
      headers: {
        Accept: 'application/json',
        'Content-Type': 'application/json',
      },
    })

    if (!response.ok) {
      throw new Error(`Failed to fetch course ${props.id}`)
    }

    const data = await response.json()
    if (currentRequestId !== requestId) return
    course.value = data
    await loadFavoriteStatus(props.id, currentRequestId)
  } catch (error) {
    if (currentRequestId !== requestId) return
    errorMessage.value = 'Could not load this course right now. Please try again.'
    console.error(error)
  } finally {
    if (currentRequestId === requestId) {
      loading.value = false
    }
  }
}

const toggleWishlist = async () => {
  if (!course.value?.id || wishlistLoading.value) return

  wishlistLoading.value = true
  wishlistError.value = ''
  wishlistMessage.value = ''

  const token = auth.token || getAuthToken()
  if (!token) {
    wishlistError.value = 'Please login first to manage wishlist.'
    wishlistLoading.value = false
    return
  }

  try {
    const url = `${apiUrl}${apiV}courses/${props.id}/favorites`
    const config = {
      headers: {
        Authorization: `Bearer ${token}`,
        Accept: 'application/json',
      },
    }

    if (isFavorite.value) {
      const { data } = await axios.delete(url, config)
      isFavorite.value = false
      wishlistMessage.value = data?.message || 'Removed from wishlist.'
    } else {
      const { data } = await axios.post(url, {}, config)
      isFavorite.value = true
      wishlistMessage.value = data?.message || 'Added to wishlist.'
    }

    await loadFavoriteStatus(props.id)
  } catch (error) {
    wishlistError.value = error?.response?.data?.message || 'Could not update wishlist.'
  } finally {
    wishlistLoading.value = false
  }
}

const handleEnroll = async () => {
  if (!course.value?.id) return

  enrollLoading.value = true
  enrollError.value = ''
  enrollMessage.value = ''

  const token = getAuthToken()
  if (!token) {
    enrollError.value = 'Please login first to enroll in this course.'
    enrollLoading.value = false
    return
  }

  try {
    const baseHeaders = {
      Accept: 'application/json',
      'Content-Type': 'application/json',
      Authorization: `Bearer ${token}`,
    }

    const joinResponse = await fetch(`${apiUrl}${apiV}courses/${props.id}/join`, {
      method: 'POST',
      headers: baseHeaders,
    })
    const joinData = await safeJson(joinResponse)

    if (!joinResponse.ok) {
      throw new Error(joinData.message || 'Unable to start enrollment.')
    }

    if (joinData.checkout_url) {
      window.location.assign(joinData.checkout_url)
      return
    }

    if (Number(course.value.price || 0) <= 0) {
      enrollMessage.value = joinData.message || 'You have joined this course successfully.'
      return
    }

    const checkoutResponse = await fetch(`${apiUrl}${apiV}courses/${props.id}/checkout`, {
      method: 'POST',
      headers: baseHeaders,
    })
    const checkoutData = await safeJson(checkoutResponse)

    if (!checkoutResponse.ok) {
      throw new Error(checkoutData.message || 'Unable to start checkout session.')
    }

    if (checkoutData.already_paid || checkoutData.inscription?.payment_status === 'paid') {
      enrollMessage.value = checkoutData.message || 'You are already enrolled in this course.'
      return
    }

    if (checkoutData.checkout_url) {
      window.location.assign(checkoutData.checkout_url)
      return
    }

    enrollMessage.value = 'Enrollment created successfully.'
  } catch (error) {
    enrollError.value = error?.message || 'Enrollment failed. Please try again.'
  } finally {
    enrollLoading.value = false
  }
}

onMounted(() => {
  loadCourse()
})

watch(
  () => props.id,
  () => {
    loadCourse()
  },
)

const formatDate = (dateString) => {
  if (!dateString) return 'N/A'
  const options = { year: 'numeric', month: 'long', day: 'numeric' }
  return new Date(dateString).toLocaleDateString('en-US', options)
}
</script>

<template>
  <div class="w-full bg-white min-h-screen">
    <!-- Breadcrumb / Back Navigation -->
    <div class="bg-[#f5f7fa] border-b border-gray-200 px-6 py-4">
      <div class="container mx-auto">
        <router-link to="/courses" class="inline-flex items-center gap-2 text-primary hover:gap-3 transition font-semibold text-sm">
          <span>←</span> Back to Courses
        </router-link>
      </div>
    </div>

    <div v-if="loading" class="py-20 px-6">
      <div class="container mx-auto flex items-center justify-center">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
      </div>
    </div>

    <div v-else-if="errorMessage" class="py-20 px-6">
      <div class="container mx-auto max-w-xl text-center bg-[#f5f7fa] border border-gray-200 rounded-xl p-8">
        <p class="text-gray-700 font-semibold mb-4">{{ errorMessage }}</p>
        <button
          class="bg-primary hover:bg-opacity-90 text-white px-6 py-3 rounded text-sm font-semibold transition"
          @click="loadCourse"
        >
          Try Again
        </button>
      </div>
    </div>

    <template v-else-if="course">
    <!-- Hero Section with Course Image -->
    <section class="bg-[#f5f7fa] py-12 px-6">
      <div class="container mx-auto grid grid-cols-1 md:grid-cols-5 gap-8 items-start">
        <!-- Course Image -->
        <div class="md:col-span-3 flex flex-col">
          <div class="h-80 w-full bg-gray-200 rounded-xl overflow-hidden shadow-lg">
            <img
              :src="
                course.image ||
                `https://ui-avatars.com/api/?name=${encodeURIComponent(course.name || 'Course')}&background=5B95A8&color=fff&size=800`
              "
              :alt="course.name || 'Course image'"
              class="w-full h-full object-cover"
            />
          </div>
          <div class="mt-4 flex gap-2">
            <span class="inline-block bg-primary text-white text-xs font-bold px-4 py-2 rounded-full">
              {{ course.interest?.name || 'General' }}
            </span>
          </div>
        </div>

        <!-- Quick Info Card -->
        <div class="md:col-span-2 flex flex-col gap-6">
          <!-- Price & Enroll Card -->
          <div class="bg-white rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 p-8">
            <div class="mb-6">
              <p class="text-gray-500 text-sm mb-2 uppercase tracking-wide font-bold">Price</p>
              <h2 class="text-4xl font-extrabold text-primary">${{ course.price || 'Free' }}</h2>
            </div>

            <button
              class="w-full bg-primary hover:bg-opacity-90 text-white px-6 py-3 rounded-lg text-sm font-bold transition shadow-md mb-3 disabled:opacity-60 disabled:cursor-not-allowed"
              :disabled="enrollLoading"
              @click="handleEnroll"
            >
              <span v-if="enrollLoading">Processing...</span>
              <span v-else>Enroll Now</span>
            </button>
            <p v-if="enrollMessage" class="text-green-600 text-sm mb-3 font-semibold">{{ enrollMessage }}</p>
            <p v-if="enrollError" class="text-red-500 text-sm mb-3 font-semibold">{{ enrollError }}</p>
            <button
              v-if="!auth.isTeacher"
              class="w-full border-2 border-primary text-primary hover:bg-[#f5f7fa] px-6 py-3 rounded-lg text-sm font-bold transition disabled:opacity-60 disabled:cursor-not-allowed"
              :disabled="wishlistLoading"
              @click="toggleWishlist"
            >
              <span v-if="wishlistLoading">Please wait...</span>
              <span v-else>{{ isFavorite ? 'Remove from Wishlist' : 'Add to Wishlist' }}</span>
            </button>
            <p v-if="wishlistMessage" class="text-green-600 text-sm mt-3 font-semibold">{{ wishlistMessage }}</p>
            <p v-if="wishlistError" class="text-red-500 text-sm mt-3 font-semibold">{{ wishlistError }}</p>
          </div>

          <!-- Teacher Info Card -->
          <div class="bg-white rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 p-6">
            <p class="text-gray-500 text-xs uppercase tracking-wide font-bold mb-4">Instructor</p>
            <div class="flex items-start gap-4">
              <div class="w-14 h-14 rounded-full bg-gradient-to-br from-primary to-blue-400 flex items-center justify-center text-white font-bold text-xl shadow-md">
                {{ (course.teacher?.name || 'T')[0] }}
              </div>
              <div class="flex-1">
                <h3 class="font-bold text-gray-800">{{ course.teacher?.name || 'Unknown' }}</h3>
                <p class="text-xs text-gray-500 mt-1">{{ course.teacher?.role || 'Instructor' }}</p>
                <p class="text-xs text-gray-400 mt-2">{{ course.teacher?.email || 'N/A' }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Course Details Section -->
    <section class="py-16 px-6">
      <div class="container mx-auto grid grid-cols-1 lg:grid-cols-3 gap-12">
        <!-- Main Content -->
        <div class="lg:col-span-2">
          <!-- About Section -->
          <div class="mb-12">
            <h2 class="text-3xl font-bold text-gray-800 mb-4">About this course</h2>
            <p class="text-gray-600 text-base leading-relaxed">
              {{ course.description || 'No description available for this course.' }}
            </p>
          </div>

          <!-- Course Highlights -->
          <div class="mb-12">
            <h3 class="text-2xl font-bold text-gray-800 mb-6">What you'll learn</h3>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div class="flex items-start gap-3">
                <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white font-bold text-sm flex-shrink-0 mt-1">✓</div>
                <span class="text-gray-700">Comprehensive course content</span>
              </div>
              <div class="flex items-start gap-3">
                <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white font-bold text-sm flex-shrink-0 mt-1">✓</div>
                <span class="text-gray-700">Expert instruction</span>
              </div>
              <div class="flex items-start gap-3">
                <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white font-bold text-sm flex-shrink-0 mt-1">✓</div>
                <span class="text-gray-700">Interactive learning experience</span>
              </div>
              <div class="flex items-start gap-3">
                <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white font-bold text-sm flex-shrink-0 mt-1">✓</div>
                <span class="text-gray-700">Certificate of completion</span>
              </div>
            </div>
          </div>

          <!-- Course Requirements -->
          <div class="mb-12">
            <h3 class="text-2xl font-bold text-gray-800 mb-6">Requirements</h3>
            <ul class="space-y-3">
              <li class="flex items-center gap-3 text-gray-700">
                <span class="text-primary font-bold">→</span> Basic understanding of fundamentals
              </li>
              <li class="flex items-center gap-3 text-gray-700">
                <span class="text-primary font-bold">→</span> Willingness to learn and practice
              </li>
              <li class="flex items-center gap-3 text-gray-700">
                <span class="text-primary font-bold">→</span> Access to a computer and internet
              </li>
            </ul>
          </div>
        </div>

        <!-- Sidebar -->
        <div class="lg:col-span-1">
          <!-- Course Stats -->
          <div class="bg-[#f5f7fa] rounded-xl p-8 mb-8 border border-gray-100">
            <h3 class="text-lg font-bold text-gray-800 mb-6">Course Information</h3>

            <div class="space-y-6">
              <!-- Duration -->
              <div>
                <p class="text-xs text-gray-500 uppercase tracking-wide font-bold mb-2">Duration</p>
                <p class="text-gray-800 font-semibold">Self-paced</p>
              </div>

              <!-- Difficulty -->
              <div>
                <p class="text-xs text-gray-500 uppercase tracking-wide font-bold mb-2">Difficulty</p>
                <p class="text-gray-800 font-semibold">Intermediate</p>
              </div>

              <!-- Category -->
              <div>
                <p class="text-xs text-gray-500 uppercase tracking-wide font-bold mb-2">Category</p>
                <p class="text-primary font-semibold">{{ course.interest?.name || 'General' }}</p>
              </div>

              <!-- Created -->
              <div>
                <p class="text-xs text-gray-500 uppercase tracking-wide font-bold mb-2">Created</p>
                <p class="text-gray-700 text-sm">{{ formatDate(course.created_at) }}</p>
              </div>

              <!-- Last Updated -->
              <div>
                <p class="text-xs text-gray-500 uppercase tracking-wide font-bold mb-2">Last Updated</p>
                <p class="text-gray-700 text-sm">{{ formatDate(course.updated_at) }}</p>
              </div>

              <!-- Students -->
              <div class="pt-4 border-t border-gray-200">
                <p class="text-xs text-gray-500 uppercase tracking-wide font-bold mb-2">Enrolled Students</p>
                <p class="text-2xl font-bold text-primary">{{ course.students?.length || 0 }}</p>
              </div>
            </div>
          </div>

          <!-- Related Info -->
          <div class="bg-white rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 p-6">
            <h3 class="text-lg font-bold text-gray-800 mb-4">Share this course</h3>
            <div class="flex gap-3">
              <button class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 py-2 rounded-lg text-sm font-bold transition">
                Facebook
              </button>
              <button class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 py-2 rounded-lg text-sm font-bold transition">
                Twitter
              </button>
            </div>
          </div>
        </div>
      </div>
    </section>
    </template>
  </div>
</template>

<style scoped></style>
