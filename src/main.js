import './assets/main.css'

import { createApp } from 'vue'
import { createPinia } from 'pinia';
import App from './App.vue'

import router from './router'
//parsley js
import $ from 'jquery';
import 'parsleyjs';
window.$ = window.jQuery = $;
const app = createApp(App)

app.use(router);
app.use(createPinia());
app.mount('#app')
