<script setup>
import { computed } from 'vue'

const props = defineProps({
  course: {
    type: Object,
    required: true,
  },
  ctaLabel: {
    type: String,
    default: 'Enroll',
  },
})

const course = computed(() => props.course ?? {})
const courseTitle = computed(() => course.value.title || course.value.name || 'Course')
const buttonLabel = computed(() => props.ctaLabel || 'Enroll')
</script>

<template>
  <div
    class="bg-white rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 overflow-hidden hover:-translate-y-1 transition duration-300 flex flex-col h-full"
  >
    <!-- Course Image Placeholder -->
    <div class="h-48 w-full bg-gray-200 relative">
      <img
        :src="
          course.image ||
          `https://ui-avatars.com/api/?name=${encodeURIComponent(courseTitle)}&background=5B95A8&color=fff&size=500`
        "
        :alt="courseTitle"
        class="w-full h-full object-cover"
      />
      <span
        class="absolute top-4 right-4 bg-white text-primary text-xs font-bold px-3 py-1 rounded-full shadow-sm"
      >
        {{ course.interest?.name || 'General' }}
      </span>
    </div>

    <!-- Course Details -->
    <div class="p-6 flex flex-col flex-grow">
      <div class="flex items-center justify-between mb-2">
        <span class="text-xs font-bold text-gray-400 uppercase tracking-wider">{{
          course.teacher?.name || 'Unknown Instructor'
        }}</span>
      </div>

      <h3 class="text-xl font-bold text-gray-800 mb-3 leading-snug">{{ courseTitle }}</h3>

      <p class="text-gray-500 text-sm leading-relaxed mb-6 flex-grow">
        {{
          course.description ||
          'No description available for this course. Enroll now to find out more!'
        }}
      </p>

      <div class="pt-4 border-t border-gray-100 flex items-center justify-between mt-auto">
        <span class="text-xl font-extrabold text-primary">${{ course.price || 'Free' }}</span>

        <router-link :to="{ name: 'course-detail', params: { id: course.id } }"
          ><button
            class="bg-brand-light text-primary hover:bg-primary hover:text-white px-4 py-2 rounded text-sm font-semibold transition shadow-sm"
          >
            {{ buttonLabel }}

            <span class="leading-none ml-1">→</span>
          </button>
        </router-link>
      </div>
    </div>
  </div>
</template>
