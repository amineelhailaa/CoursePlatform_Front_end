import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/HomeView.vue'
import LoginView from '@/views/LoginView.vue'
import CoursesView from '../views/CoursesView.vue'
import FAQView from '../views/FAQView.vue'
import ContactView from '../views/ContactView.vue'
import CourseDetail from '@/views/CourseDetail.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView,
    },
    {
      path: '/courses',
      name: 'courses',
      component: CoursesView,
    },
    {
      path: '/about',
      name: 'about',
      // route level code-splitting
      // this generates a separate chunk (About.[hash].js) for this route
      // which is lazy-loaded when the route is visited.
      component: () => import('../views/AboutView.vue'),
    },
    {
      path: '/faq',
      name: 'faq',
      component: FAQView,
    },
    {
      path: '/contact',
      name: 'contact',
      component: ContactView,
    },
    {
      path: '/login',
      name: 'login',
      component: ()=>import('../views/LoginView.vue')
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('../views/RegisterView.vue'),
    },
    {
      path: '/courses/:id',
      name: 'course-detail',
      component: CourseDetail,
      props: true,
    },
    {
      path: '/payments/success',
      name: 'payments-success',
      component: () => import('../views/PaymentSuccessView.vue'),
    },
    {
      path: '/payments/cancel',
      name: 'payments-cancel',
      component: () => import('../views/PaymentCancelView.vue'),
    },
    {
      path: '/teacher',
      name: 'teacher-dashboard',
      component: () => import('../views/TeacherDashboardView.vue'),
    },
    {
      path: '/teacher/courses/create',
      name: 'teacher-create-course',
      component: () => import('../views/TeacherCreateCourseView.vue'),
    },
    {
      path: '/teacher/courses',
      name: 'teacher-my-courses',
      component: () => import('../views/TeacherMyCoursesView.vue'),
    },
    {
      path: '/profile',
      name: 'edit profile',
      component: () => import('../views/ProfileView.vue'),

    },
    {
      path: '/studing',
      name: 'studing',
      component: () => import('../views/StudingView.vue'),
    }
  ],
})

export default router
