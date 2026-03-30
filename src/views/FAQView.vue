<script setup>
import { ref } from 'vue'

const openIndex = ref(null)
const faqs = [
  {
    question: 'How do I enroll in a course?',
    answer:
      'Go to the Courses page, pick a course, then click Enroll. If you are not logged in yet, you will be asked to sign in first.',
  },
  {
    question: 'Do I get a certificate after completion?',
    answer:
      'Yes. Eligible courses include a verified digital certificate once you complete all required lessons and assignments.',
  },
  {
    question: 'Can I learn on mobile devices?',
    answer:
      'Yes, the platform is responsive and works on phones and tablets so you can continue learning anywhere.',
  },
  {
    question: 'What is your refund policy?',
    answer:
      'We offer a 30-day money-back guarantee. Contact support within 30 days of purchase to request a refund.',
  },
]

const toggleFaq = (index) => {
  openIndex.value = openIndex.value === index ? null : index
}
</script>

<template>
  <div class="w-full bg-[#f5f7fa] py-16 px-6">
    <main>
      <div class="container mx-auto max-w-3xl">
        <div class="mb-12 text-center">
          <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-white text-primary text-3xl shadow-[0_4px_10px_rgba(0,0,0,0.1)] mb-6">
            ❓
          </div>
          <h1 class="text-4xl font-bold text-gray-800 mb-4">Frequently Asked Questions</h1>
          <p class="text-gray-500 text-base leading-relaxed max-w-2xl mx-auto">
            Click a question to show or hide its answer.
          </p>
        </div>

        <div class="space-y-4">
          <div
            v-for="(faq, index) in faqs"
            :key="faq.question"
            class="bg-white rounded-2xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50"
          >
            <button
              type="button"
              class="w-full p-6 text-left flex items-center justify-between gap-4"
              @click="toggleFaq(index)"
            >
              <h3 class="text-lg font-bold text-gray-800">{{ faq.question }}</h3>
              <span class="text-primary text-xl leading-none">{{ openIndex === index ? '−' : '+' }}</span>
            </button>

            <div v-if="openIndex === index" class="px-6 pb-6">
              <p class="text-gray-600 text-sm leading-relaxed">
                {{ faq.answer }}
              </p>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

