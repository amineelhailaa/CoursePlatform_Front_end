<script setup>
import { ref } from 'vue';

defineProps({
  id: {
    type: String,
    required: true,
  }
});

const course = ref({
  id: null,
  name: '',
  description: '',
  price: 0,
  interest: null,
  teacher: null,
  created_at: null,
  updated_at: null,
  students: [],
  groups: []
});
console.log(course)
const formatDate = (dateString) => {
  if (!dateString) return 'N/A';
  const options = { year: 'numeric', month: 'long', day: 'numeric' };
  return new Date(dateString).toLocaleDateString('en-US', options);
};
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

            <button class="w-full bg-primary hover:bg-opacity-90 text-white px-6 py-3 rounded-lg text-sm font-bold transition shadow-md mb-3">
              Enroll Now
            </button>
            <button class="w-full border-2 border-primary text-primary hover:bg-[#f5f7fa] px-6 py-3 rounded-lg text-sm font-bold transition">
              Add to Wishlist
            </button>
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
  </div>
</template>

<style scoped></style>
