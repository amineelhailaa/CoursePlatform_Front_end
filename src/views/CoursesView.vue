<script setup>
import { ref, onMounted } from 'vue'
import CourseCard from '../components/CourseCard.vue'

// Simulating an API call to fetch courses
const courses = ref([])
const loading = ref(true)

onMounted(() => {
  // Simulate API delay
  setTimeout(() => {
    courses.value = [
      {
        id: 1,
        title: 'Complete Web Development Bootcamp',
        description: 'Learn HTML, CSS, JavaScript, Vue, and Tailwind from scratch by building real-world projects.',
        instructor: 'Sarah Jenkins',
        price: '89.99',
        rating: '4.9',
        category: 'Development',
        image: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=600&q=80'
      },
      {
        id: 2,
        title: 'Mastering UI/UX Design',
        description: 'Design beautiful, functional user interfaces using Figma and modern design principles.',
        instructor: 'Alex Rivera',
        price: '64.50',
        rating: '4.8',
        category: 'Design',
        image: 'https://images.unsplash.com/photo-1561070791-2526d30994b5?auto=format&fit=crop&w=600&q=80'
      },
      {
        id: 3,
        title: 'Advanced JavaScript Concepts',
        description: 'Dive deep into closures, prototypes, async programming, and complex data structures.',
        instructor: 'David Kim',
        price: '45.00',
        rating: '4.7',
        category: 'Programming',
        image: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?auto=format&fit=crop&w=600&q=80'
      },
      {
        id: 4,
        title: 'Data Science with Python',
        description: 'Learn data analysis, visualization, and machine learning using Pandas, NumPy, and Scikit-Learn.',
        instructor: 'Emily Chen',
        price: '95.00',
        rating: '4.9',
        category: 'Data Science',
        image: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=600&q=80'
      },
      {
        id: 5,
        title: 'Digital Marketing Fundamentals',
        description: 'Understand SEO, content marketing, and social media strategies to grow any business.',
        instructor: 'Michael Brown',
        price: '30.00',
        rating: '4.6',
        category: 'Marketing',
        image: 'https://images.unsplash.com/photo-1432888498266-38ffec3eaf0a?auto=format&fit=crop&w=600&q=80'
      },
      {
        id: 6,
        title: 'Introduction to Cloud Computing',
        description: 'Get started with AWS, Azure, and Google Cloud to deploy scalable applications.',
        instructor: 'Jessica Wong',
        price: '55.99',
        rating: '4.8',
        category: 'IT & Cloud',
        image: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=600&q=80'
      }
    ]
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
            Browse through our extensive catalog of professional courses. Learn from industry experts and take your career to the next level.
          </p>
        </div>

        <!-- Filter/Search Placeholder -->
        <div class="mb-10 flex flex-col md:flex-row justify-between items-center gap-4 bg-white p-4 rounded-xl shadow-sm border border-gray-100">
          <div class="flex items-center w-full md:w-1/2 bg-[#f5f7fa] rounded-lg px-4 py-2">
            <span class="text-gray-400 mr-2">🔍</span>
            <input type="text" placeholder="Search courses..." class="bg-transparent border-none outline-none w-full text-sm text-gray-700 placeholder-gray-400" />
          </div>
          <div class="flex gap-4 w-full md:w-auto">
            <select class="bg-[#f5f7fa] border-none outline-none text-sm text-gray-700 rounded-lg px-4 py-2 w-full md:w-auto cursor-pointer">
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

