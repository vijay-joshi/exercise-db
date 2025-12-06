<script setup lang="ts">
import { ref, onMounted } from 'vue'
import MuscleMap from './components/MuscleMap.vue'
import ExerciseGrid from './components/ExerciseGrid.vue'

const selectedMuscle = ref<string | null>(null)
const isLoaded = ref(false)

onMounted(() => {
  setTimeout(() => {
    isLoaded.value = true
  }, 100)
})

const handleMuscleSelect = (muscle: string) => {
  selectedMuscle.value = muscle
}
</script>

<template>
  <div class="min-h-screen relative">
    <!-- Header -->
    <header
      class="fixed top-0 left-0 right-0 z-50 backdrop-blur-md bg-lab-darker/80 border-b border-neon-cyan/20"
      :class="{ 'animate-slide-down': isLoaded }"
    >
      <div class="container mx-auto px-6 py-4">
        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-4">
            <div class="w-2 h-2 bg-neon-cyan rounded-full animate-pulse-neon"></div>
            <h1 class="font-display text-3xl md:text-4xl font-bold text-neon-cyan text-glow-cyan tracking-wider">
              EXER<span class="text-neon-magenta text-glow-magenta">MAP</span>
            </h1>
          </div>
          <div class="hidden md:flex items-center space-x-2 font-mono text-xs text-neon-cyan/60">
            <span class="px-2 py-1 border border-neon-cyan/30 rounded">v1.0.0</span>
            <span class="px-2 py-1 border border-neon-cyan/30 rounded">NEURAL ANATOMY LAB</span>
          </div>
        </div>
      </div>
    </header>

    <!-- Main Content -->
    <main class="pt-24 pb-12 px-6">
      <div class="container mx-auto max-w-7xl">
        <!-- Hero Section -->
        <div
          class="text-center mb-16 space-y-6"
          :class="{ 'animate-fade-in-up': isLoaded }"
          style="animation-delay: 0.2s"
        >
          <div class="inline-block">
            <p class="font-accent text-neon-magenta text-sm md:text-base tracking-widest uppercase mb-2 text-glow-magenta">
              // Interactive Muscle Database v2.0
            </p>
          </div>
          <h2 class="font-display text-4xl md:text-6xl font-bold text-neon-cyan leading-tight">
            EXPLORE THE
            <span class="block text-neon-purple text-glow-purple mt-2">ANATOMY MATRIX</span>
          </h2>
          <p class="font-mono text-neon-cyan/70 max-w-2xl mx-auto text-sm md:text-base">
            Click on any muscle group to discover targeted exercises. Powered by 1,500+ exercise database
            with real-time GIF demonstrations and step-by-step neural guidance protocols.
          </p>

          <!-- Status Bar -->
          <div class="flex items-center justify-center space-x-6 mt-8 font-mono text-xs">
            <div class="flex items-center space-x-2">
              <div class="w-2 h-2 bg-neon-cyan rounded-full animate-pulse"></div>
              <span class="text-neon-cyan/60">SYSTEM: <span class="text-neon-cyan">ONLINE</span></span>
            </div>
            <div class="flex items-center space-x-2">
              <div class="w-2 h-2 bg-neon-magenta rounded-full animate-pulse" style="animation-delay: 0.5s"></div>
              <span class="text-neon-cyan/60">DATABASE: <span class="text-neon-magenta">ACTIVE</span></span>
            </div>
          </div>
        </div>

        <!-- Muscle Map Section -->
        <div
          class="grid lg:grid-cols-2 gap-12 items-start"
          :class="{ 'animate-fade-in': isLoaded }"
          style="animation-delay: 0.4s"
        >
          <!-- Left: Muscle Map -->
          <div class="space-y-6">
            <div class="border-glow-cyan rounded-lg p-6 bg-lab-darker/50 backdrop-blur-sm scanline">
              <div class="flex items-center justify-between mb-6">
                <h3 class="font-display text-xl font-semibold text-neon-cyan text-glow-cyan">
                  NEURAL MAP
                </h3>
                <div class="flex space-x-2">
                  <button class="px-3 py-1 text-xs font-mono border border-neon-cyan/40 rounded text-neon-cyan hover:bg-neon-cyan/10 hover:border-neon-cyan transition-all">
                    FRONT
                  </button>
                  <button class="px-3 py-1 text-xs font-mono border border-neon-cyan/20 rounded text-neon-cyan/40 hover:bg-neon-cyan/10 hover:border-neon-cyan/40 transition-all">
                    BACK
                  </button>
                </div>
              </div>

              <MuscleMap @muscle-selected="handleMuscleSelect" />

              <!-- Legend -->
              <div class="mt-6 pt-6 border-t border-neon-cyan/20 space-y-3">
                <p class="font-mono text-xs text-neon-cyan/60 uppercase tracking-wider">LEGEND</p>
                <div class="grid grid-cols-2 gap-3 font-mono text-xs">
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-neon-cyan/30 border border-neon-cyan rounded"></div>
                    <span class="text-neon-cyan/70">Primary Target</span>
                  </div>
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-neon-magenta/30 border border-neon-magenta rounded"></div>
                    <span class="text-neon-cyan/70">Secondary Target</span>
                  </div>
                </div>
              </div>
            </div>

            <!-- Selected Muscle Info -->
            <div
              v-if="selectedMuscle"
              class="border-glow-magenta rounded-lg p-6 bg-lab-darker/50 backdrop-blur-sm animate-fade-in"
            >
              <div class="flex items-center space-x-3 mb-3">
                <div class="w-3 h-3 bg-neon-magenta rounded-full animate-pulse-neon"></div>
                <h4 class="font-display text-lg font-semibold text-neon-magenta text-glow-magenta uppercase">
                  {{ selectedMuscle }}
                </h4>
              </div>
              <p class="font-mono text-xs text-neon-cyan/60">
                // Scanning database for targeted exercises...
              </p>
            </div>
          </div>

          <!-- Right: Exercise Grid -->
          <div class="space-y-6">
            <ExerciseGrid :muscle="selectedMuscle" />
          </div>
        </div>
      </div>
    </main>

    <!-- Footer -->
    <footer class="border-t border-neon-cyan/20 py-6 mt-12 backdrop-blur-md bg-lab-darker/50">
      <div class="container mx-auto px-6">
        <div class="flex flex-col md:flex-row items-center justify-between space-y-4 md:space-y-0">
          <p class="font-mono text-xs text-neon-cyan/50">
            © 2025 ExerMap Neural Systems • Powered by ExerciseDB API
          </p>
          <div class="flex items-center space-x-4 font-mono text-xs text-neon-cyan/50">
            <a href="#" class="hover:text-neon-cyan transition-colors">Documentation</a>
            <span>•</span>
            <a href="#" class="hover:text-neon-cyan transition-colors">API</a>
            <span>•</span>
            <a href="#" class="hover:text-neon-cyan transition-colors">GitHub</a>
          </div>
        </div>
      </div>
    </footer>
  </div>
</template>

<style scoped>
@keyframes slide-down {
  from {
    transform: translateY(-100%);
    opacity: 0;
  }
  to {
    transform: translateY(0);
    opacity: 1;
  }
}

@keyframes fade-in-up {
  from {
    transform: translateY(20px);
    opacity: 0;
  }
  to {
    transform: translateY(0);
    opacity: 1;
  }
}

@keyframes fade-in {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.animate-slide-down {
  animation: slide-down 0.6s cubic-bezier(0.16, 1, 0.3, 1);
}

.animate-fade-in-up {
  animation: fade-in-up 0.8s cubic-bezier(0.16, 1, 0.3, 1);
  opacity: 0;
  animation-fill-mode: forwards;
}

.animate-fade-in {
  animation: fade-in 0.8s ease-out;
  opacity: 0;
  animation-fill-mode: forwards;
}
</style>
