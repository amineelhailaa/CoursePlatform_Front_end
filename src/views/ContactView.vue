<script setup>
</script>

<template>
  <div class="w-full bg-[#f5f7fa] py-16 px-6">
    <main>
      <div class="container mx-auto max-w-4xl">
        <!-- Header -->
        <div class="mb-12 text-center">
          <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-white text-primary text-3xl shadow-[0_4px_10px_rgba(0,0,0,0.1)] mb-6">
            💬
          </div>
          <h1 class="text-4xl font-bold text-gray-800 mb-4">Contact Us</h1>
          <p class="text-gray-500 text-base leading-relaxed max-w-2xl mx-auto">
            Have a question, feedback, or need assistance? We're here to help. Reach out to our team using the form below.
          </p>
        </div>

        <div class="flex flex-col md:flex-row gap-8">
          <!-- Form Section -->
          <div class="bg-white p-8 rounded-2xl shadow-[0_4px_20px_rgba(0,0,0,0.05)] border border-gray-50 flex-grow md:w-2/3">
            <form @submit.prevent>
              <div class="mb-5">
                <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Full Name</label>
                <input type="text" placeholder="John Doe" class="w-full bg-[#f7fafc] border-none rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none focus:ring-2 focus:ring-primary/20" />
              </div>
              <div class="mb-5">
                <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Email Address</label>
                <input type="email" placeholder="john@example.com" class="w-full bg-[#f7fafc] border-none rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none focus:ring-2 focus:ring-primary/20" />
              </div>
              <div class="mb-6">
                <label class="block text-xs font-bold text-gray-400 uppercase mb-2">Message</label>
                <textarea rows="4" placeholder="How can we help you?" class="w-full bg-[#f7fafc] border-none rounded-lg px-4 py-3 text-sm text-gray-800 font-medium outline-none focus:ring-2 focus:ring-primary/20 resize-none"></textarea>
              </div>
              <button class="bg-primary hover:bg-opacity-90 text-white px-6 py-3 rounded-xl text-sm font-semibold transition shadow-sm w-full">
                Send Message
              </button>
            </form>
          </div>

          <!-- Contact Details Section -->
          <div class="bg-primary p-8 rounded-2xl shadow-lg border border-primary text-white flex-grow md:w-1/3 flex flex-col justify-center">
            <h3 class="text-xl font-bold mb-6">Contact Information</h3>

            <div class="mb-6">
              <h4 class="text-xs font-bold text-white/70 uppercase mb-1">Email</h4>
              <p class="text-sm font-medium">support@edulearn.com</p>
            </div>

            <div class="mb-6">
              <h4 class="text-xs font-bold text-white/70 uppercase mb-1">Phone</h4>
              <p class="text-sm font-medium">+1 (555) 123-4567</p>
            </div>

            <div>
              <h4 class="text-xs font-bold text-white/70 uppercase mb-1">Headquarters</h4>
              <p class="text-sm font-medium leading-relaxed">
                123 Education Lane,<br/>
                Suite 400<br/>
                Tech City, San Francisco, CA
              </p>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

