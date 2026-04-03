<script setup>
import { useAuthStore } from '@/stores/auth.js'
</script>

<template>
  <div class="w-full bg-white">

    <!-- Hero Section -->
    <section class="bg-[#f5f7fa] py-20 px-6">
      <div class="container mx-auto flex flex-col md:flex-row items-center justify-between">
        <!-- Hero Text -->
        <div class="md:w-1/2 max-w-xl">
          <h1 class="text-5xl font-bold text-gray-800 leading-tight mb-4">
            Lessons and insights <br>
            <span class="text-primary">from top experts</span>
          </h1>
          <p class="text-gray-500 mb-8 text-base">
            Where to grow your career as a professional: site or social media? Enroll now to level up your skills.
          </p>

          <router-link to="/register" v-if="!useAuthStore().isLogged" class="bg-primary hover:bg-opacity-90 text-white px-8 py-3 rounded text-sm font-semibold transition shadow-md">
            Register
          </router-link>
        </div>

        <!-- Hero Image Placeholder -->
        <div class="md:w-1/2 flex justify-center mt-12 md:mt-0">
          <div class="relative w-[400px] h-[300px]">
            <img src="../assets/homePageImage.jpg" alt="Illustration" class="w-full h-full object-cover rounded-xl shadow-lg" />
          </div>
        </div>
      </div>
    </section>

    <!-- Clients Section -->
    <section class="py-12 bg-white px-6">
      <div class="container mx-auto text-center">
        <h2 class="text-2xl font-bold text-gray-800 mb-2">Our Partners</h2>
        <p class="text-gray-500 mb-8 text-sm">We have been working with some Fortune 500+ universities and companies</p>

        <!-- Logos row -->
        <div class="flex flex-wrap items-center justify-center gap-12 md:gap-20 opacity-50 grayscale">
          <!-- Stand-in abstract icons or text for logos -->
          <div class="text-2xl font-bold flex items-center gap-2"><div class="w-8 h-8 rounded-full border-4 border-gray-400"></div></div>
          <div class="text-xl font-bold uppercase tracking-widest border-t-2 border-b-2 border-gray-400 py-1">TechCorp</div>
          <div class="text-2xl font-black italic text-gray-500">LogoIpsum</div>
          <div class="flex flex-col gap-1 items-center"><div class="w-10 h-3 bg-gray-400 rounded"></div><div class="w-6 h-3 bg-gray-400 rounded"></div></div>
          <div class="font-serif text-2xl font-bold">Univerio</div>
        </div>
      </div>
    </section>

    <!-- Features Section -->
    <section class="py-16 bg-white px-6">
      <div class="container mx-auto text-center">
        <h2 class="text-3xl font-bold text-gray-800 mb-3 max-w-lg mx-auto leading-tight">
          Manage your entire learning journey in a single system
        </h2>
        <p class="text-gray-500 mb-12 text-sm">Who is EduLearn suitable for?</p>

        <!-- 3 Feature Cards -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
          <!-- Card 1 -->
          <div class="bg-white p-8 rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 text-center flex flex-col items-center hover:-translate-y-1 transition duration-300">
            <div class="w-16 h-16 bg-blue-50 text-primary rounded-tl-lg rounded-br-lg rounded-tr-3xl rounded-bl-3xl flex items-center justify-center text-3xl mb-6">
              👨‍🎓
            </div>
            <h3 class="text-xl font-bold text-gray-800 mb-3 leading-snug">Students &<br>Learners</h3>
            <p class="text-gray-500 text-sm leading-relaxed">
              Our learning management software provides full automation of course completions and certificates.
            </p>
          </div>

          <!-- Card 2 -->
          <div class="bg-white p-8 rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 text-center flex flex-col items-center hover:-translate-y-1 transition duration-300">
            <div class="w-16 h-16 bg-blue-50 text-primary rounded-tl-lg rounded-br-lg rounded-tr-3xl rounded-bl-3xl flex items-center justify-center text-3xl mb-6">
              🏫
            </div>
            <h3 class="text-xl font-bold text-gray-800 mb-3 leading-snug">National<br>Associations</h3>
            <p class="text-gray-500 text-sm leading-relaxed">
              Our membership management software provides full automation of membership renewals and payments.
            </p>
          </div>

          <!-- Card 3 -->
          <div class="bg-white p-8 rounded-xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 text-center flex flex-col items-center hover:-translate-y-1 transition duration-300">
            <div class="w-16 h-16 bg-blue-50 text-primary rounded-tl-lg rounded-br-lg rounded-tr-3xl rounded-bl-3xl flex items-center justify-center text-3xl mb-6">
              🤝
            </div>
            <h3 class="text-xl font-bold text-gray-800 mb-3 leading-snug">Clubs And<br>Groups</h3>
            <p class="text-gray-500 text-sm leading-relaxed">
              Our community management software provides full automation of group tracking and engagements.
            </p>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
/* Scoped styles are largely replaced by utility classes */
</style>
