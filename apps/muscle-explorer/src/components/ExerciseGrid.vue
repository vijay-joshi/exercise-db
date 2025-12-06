<script setup lang="ts">
import { ref, watch, computed } from 'vue'

interface Exercise {
  exerciseId: string
  name: string
  gifUrl: string
  targetMuscles: string[]
  bodyParts: string[]
  equipments: string[]
  secondaryMuscles: string[]
  instructions: string[]
}

const props = defineProps<{
  muscle: string | null
}>()

const exercises = ref<Exercise[]>([])
const loading = ref(false)
const error = ref<string | null>(null)
const selectedExercise = ref<Exercise | null>(null)

// Use the parent API (assuming it runs on localhost:3000 or similar)
const API_BASE = import.meta.env.VITE_API_BASE || 'http://localhost:3000/api/v1'

const fetchExercises = async (muscle: string) => {
  loading.value = true
  error.value = null

  try {
    const response = await fetch(`${API_BASE}/muscles/${muscle}/exercises?limit=20`)
    if (!response.ok) {
      throw new Error('Failed to fetch exercises')
    }
    const data = await response.json()
    exercises.value = data.data || []
  } catch (err) {
    error.value = err instanceof Error ? err.message : 'An error occurred'
    exercises.value = []
  } finally {
    loading.value = false
  }
}

watch(() => props.muscle, (newMuscle) => {
  selectedExercise.value = null
  if (newMuscle) {
    fetchExercises(newMuscle)
  } else {
    exercises.value = []
  }
}, { immediate: true })

const exerciseCount = computed(() => exercises.value.length)
</script>

<template>
  <div class="exercise-grid-container">
    <!-- Empty State -->
    <div
      v-if="!muscle"
      class="border-glow-cyan rounded-lg p-12 bg-lab-darker/30 backdrop-blur-sm text-center"
    >
      <div class="space-y-4">
        <div class="w-16 h-16 mx-auto border-2 border-neon-cyan/40 rounded-full flex items-center justify-center animate-pulse">
          <svg class="w-8 h-8 text-neon-cyan/60" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
          </svg>
        </div>
        <p class="font-mono text-sm text-neon-cyan/60">
          // Select a muscle group to begin analysis
        </p>
      </div>
    </div>

    <!-- Loading State -->
    <div
      v-else-if="loading"
      class="border-glow-cyan rounded-lg p-12 bg-lab-darker/30 backdrop-blur-sm"
    >
      <div class="space-y-4 text-center">
        <div class="inline-flex space-x-2">
          <div class="w-3 h-3 bg-neon-cyan rounded-full animate-pulse"></div>
          <div class="w-3 h-3 bg-neon-cyan rounded-full animate-pulse" style="animation-delay: 0.2s"></div>
          <div class="w-3 h-3 bg-neon-cyan rounded-full animate-pulse" style="animation-delay: 0.4s"></div>
        </div>
        <p class="font-mono text-sm text-neon-cyan/60">
          // Scanning neural database...
        </p>
      </div>
    </div>

    <!-- Error State -->
    <div
      v-else-if="error"
      class="border-glow-magenta rounded-lg p-8 bg-lab-darker/30 backdrop-blur-sm"
    >
      <div class="space-y-3 text-center">
        <p class="font-mono text-sm text-neon-magenta">ERROR: {{ error }}</p>
        <p class="font-mono text-xs text-neon-cyan/60">
          // Unable to establish connection to database
        </p>
      </div>
    </div>

    <!-- Exercise Grid -->
    <div v-else class="space-y-6">
      <!-- Header -->
      <div class="border-glow-cyan rounded-lg p-4 bg-lab-darker/50 backdrop-blur-sm">
        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-3">
            <div class="w-2 h-2 bg-neon-cyan rounded-full animate-pulse"></div>
            <h3 class="font-display text-lg font-semibold text-neon-cyan text-glow-cyan">
              EXERCISES FOUND
            </h3>
          </div>
          <span class="font-mono text-2xl font-bold text-neon-magenta text-glow-magenta">
            {{ exerciseCount }}
          </span>
        </div>
      </div>

      <!-- Exercise Cards -->
      <div class="space-y-4 max-h-[600px] overflow-y-auto pr-2 custom-scrollbar">
        <div
          v-for="(exercise, index) in exercises"
          :key="exercise.exerciseId"
          class="exercise-card border-glow-cyan rounded-lg overflow-hidden bg-lab-darker/40 backdrop-blur-sm hover:border-neon-magenta hover:box-glow-magenta transition-all duration-300 cursor-pointer group"
          :style="{ animationDelay: `${index * 0.05}s` }"
          @click="selectedExercise = exercise"
        >
          <div class="p-4">
            <div class="flex items-start space-x-4">
              <!-- GIF Thumbnail -->
              <div class="flex-shrink-0 w-20 h-20 rounded bg-lab-darker border border-neon-cyan/30 overflow-hidden group-hover:border-neon-magenta transition-colors">
                <img
                  :src="exercise.gifUrl"
                  :alt="exercise.name"
                  class="w-full h-full object-cover"
                  loading="lazy"
                />
              </div>

              <!-- Info -->
              <div class="flex-1 min-w-0 space-y-2">
                <h4 class="font-display text-base font-semibold text-neon-cyan group-hover:text-neon-magenta transition-colors truncate">
                  {{ exercise.name.toUpperCase() }}
                </h4>

                <div class="flex flex-wrap gap-2">
                  <span
                    v-for="muscle in exercise.targetMuscles"
                    :key="muscle"
                    class="px-2 py-0.5 text-xs font-mono bg-neon-cyan/20 text-neon-cyan border border-neon-cyan/40 rounded"
                  >
                    {{ muscle }}
                  </span>
                  <span
                    v-for="equip in exercise.equipments.slice(0, 2)"
                    :key="equip"
                    class="px-2 py-0.5 text-xs font-mono bg-neon-purple/10 text-neon-purple/80 border border-neon-purple/30 rounded"
                  >
                    {{ equip }}
                  </span>
                </div>

                <p class="font-mono text-xs text-neon-cyan/50">
                  // Click for details
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Exercise Detail Modal -->
    <Teleport to="body">
      <div
        v-if="selectedExercise"
        class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-lab-dark/90 backdrop-blur-md animate-fade-in"
        @click.self="selectedExercise = null"
      >
        <div class="border-glow-magenta rounded-lg p-6 bg-lab-darker max-w-2xl w-full max-h-[90vh] overflow-y-auto scanline">
          <!-- Header -->
          <div class="flex items-start justify-between mb-6">
            <div>
              <h3 class="font-display text-2xl font-bold text-neon-magenta text-glow-magenta uppercase mb-2">
                {{ selectedExercise.name }}
              </h3>
              <p class="font-mono text-xs text-neon-cyan/60">
                ID: {{ selectedExercise.exerciseId }}
              </p>
            </div>
            <button
              @click="selectedExercise = null"
              class="w-8 h-8 flex items-center justify-center border border-neon-cyan/40 rounded text-neon-cyan hover:bg-neon-cyan/10 hover:border-neon-cyan transition-all"
            >
              ✕
            </button>
          </div>

          <!-- GIF -->
          <div class="mb-6 rounded-lg overflow-hidden border border-neon-cyan/30">
            <img
              :src="selectedExercise.gifUrl"
              :alt="selectedExercise.name"
              class="w-full h-auto"
            />
          </div>

          <!-- Details -->
          <div class="space-y-4">
            <!-- Target Muscles -->
            <div>
              <p class="font-mono text-xs text-neon-cyan/60 uppercase tracking-wider mb-2">Primary Targets</p>
              <div class="flex flex-wrap gap-2">
                <span
                  v-for="muscle in selectedExercise.targetMuscles"
                  :key="muscle"
                  class="px-3 py-1 text-sm font-mono bg-neon-cyan/20 text-neon-cyan border border-neon-cyan/40 rounded"
                >
                  {{ muscle }}
                </span>
              </div>
            </div>

            <!-- Secondary Muscles -->
            <div v-if="selectedExercise.secondaryMuscles.length">
              <p class="font-mono text-xs text-neon-cyan/60 uppercase tracking-wider mb-2">Secondary Targets</p>
              <div class="flex flex-wrap gap-2">
                <span
                  v-for="muscle in selectedExercise.secondaryMuscles"
                  :key="muscle"
                  class="px-3 py-1 text-sm font-mono bg-neon-magenta/20 text-neon-magenta border border-neon-magenta/40 rounded"
                >
                  {{ muscle }}
                </span>
              </div>
            </div>

            <!-- Equipment -->
            <div>
              <p class="font-mono text-xs text-neon-cyan/60 uppercase tracking-wider mb-2">Equipment</p>
              <div class="flex flex-wrap gap-2">
                <span
                  v-for="equip in selectedExercise.equipments"
                  :key="equip"
                  class="px-3 py-1 text-sm font-mono bg-neon-purple/10 text-neon-purple border border-neon-purple/30 rounded"
                >
                  {{ equip }}
                </span>
              </div>
            </div>

            <!-- Instructions -->
            <div>
              <p class="font-mono text-xs text-neon-cyan/60 uppercase tracking-wider mb-3">Instructions</p>
              <div class="space-y-2">
                <div
                  v-for="(instruction, index) in selectedExercise.instructions"
                  :key="index"
                  class="flex items-start space-x-3 p-3 bg-lab-dark/50 rounded border border-neon-cyan/20"
                >
                  <span class="font-mono text-xs text-neon-magenta font-bold">{{ index + 1 }}</span>
                  <p class="font-mono text-xs text-neon-cyan/80 flex-1">
                    {{ instruction.replace(/^Step:\d+\s*/, '') }}
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </Teleport>
  </div>
</template>

<style scoped>
.exercise-card {
  animation: slide-in 0.4s cubic-bezier(0.16, 1, 0.3, 1);
  animation-fill-mode: both;
}

@keyframes slide-in {
  from {
    opacity: 0;
    transform: translateX(-20px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

.custom-scrollbar::-webkit-scrollbar {
  width: 6px;
}

.custom-scrollbar::-webkit-scrollbar-track {
  background: rgba(6, 9, 22, 0.5);
}

.custom-scrollbar::-webkit-scrollbar-thumb {
  background: var(--neon-cyan);
  border-radius: 3px;
}

.custom-scrollbar::-webkit-scrollbar-thumb:hover {
  background: var(--neon-magenta);
}
</style>
