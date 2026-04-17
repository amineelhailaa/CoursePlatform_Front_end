# Course Platform - Frontend

Welcome to the frontend repository for the **Course Platform**. This project is built using modern web development tools to provide a fast, responsive, and seamless learning experience.

## 🚀 Tech Stack

This project is scaffolded with [Vite](https://vitejs.dev/) and powered by:

* **Framework:** [Vue 3](https://vuejs.org/) (Composition API)
* **Routing:** [Vue Router](https://router.vuejs.org/)
* **State Management:** [Pinia](https://pinia.vuejs.org/)
* **Styling:** [Tailwind CSS](https://tailwindcss.com/) & PostCSS
* **HTTP Client:** [Axios](https://axios-http.com/)
* **Validation & DOM:** [jQuery](https://jquery.com/) & [Parsley.js](https://parsleyjs.org/)
* **Formatting:** [Prettier](https://prettier.io/)

## 🛠️ Prerequisites

Ensure you have the following installed on your machine:
- Node.js (`^20.19.0` or `>=22.12.0`)
- npm (Node Package Manager)

## 📦 Project Setup

Clone the repository and install the dependencies:

```sh
# Clone the repository
git clone https://github.com/amineelhailaa/CoursePlatform_Front_end.git

# Navigate to the directory
cd CoursePlatform_Front_end

# Install dependencies
npm install
```

## 💻 Development Commands

Here are the available scripts to run and build the application:

### Start the Development Server
Compiles the application with hot-module replacement (HMR) for local development:
```sh
npm run dev
```

### Build for Production
Compiles and minifies the application for production deployment:
```sh
npm run build
```

### Preview the Production Build
Locally preview the built application before deploying:
```sh
npm run preview
```

### Format Code
Formats the source code automatically using Prettier:
```sh
npm run format
```

## ⚙️ Recommended IDE Setup

For the best developer experience, we recommend:
- **Editor:** [VS Code](https://code.visualstudio.com/)
- **Extensions:** [Vue - Official (Volar)](https://marketplace.visualstudio.com/items?itemName=Vue.volar) (Ensure Vetur is disabled if previously installed).

## 🌐 Environment Variables

If your application interacts with a backend API (using Axios), you may need to define environment variables. Create a `.env` file in the root directory and add your API endpoints or configuration keys:

```env
VITE_API_BASE_URL=http://localhost:8000/api
```

*(Adjust variables as needed based on your backend integration)*

## 🤝 Contributing

1. Fork the project.
2. Create your feature branch (`git checkout -b feature/AmazingFeature`).
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.
