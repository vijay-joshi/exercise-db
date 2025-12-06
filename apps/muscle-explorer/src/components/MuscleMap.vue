<script setup lang="ts">
import { ref } from 'vue'

const emit = defineEmits<{
  muscleSelected: [muscle: string]
}>()

const hoveredMuscle = ref<string | null>(null)
const selectedMuscle = ref<string | null>(null)

const muscles = [
  { name: 'chest', label: 'Chest', cx: '200', cy: '180' },
  { name: 'abs', label: 'Abs', cx: '200', cy: '240' },
  { name: 'biceps', label: 'Biceps', cx: '140', cy: '200' },
  { name: 'triceps', label: 'Triceps', cx: '260', cy: '200' },
  { name: 'shoulders', label: 'Shoulders', cx: '200', cy: '140' },
  { name: 'quads', label: 'Quads', cx: '200', cy: '340' },
  { name: 'calves', label: 'Calves', cx: '200', cy: '420' },
  { name: 'forearms', label: 'Forearms', cx: '140', cy: '260' },
]

const selectMuscle = (muscle: string) => {
  selectedMuscle.value = muscle
  emit('muscleSelected', muscle)
}
</script>

<template>
  <div class="muscle-map-container">
    <svg
      viewBox="0 0 400 500"
      class="w-full h-auto max-w-md mx-auto"
      style="filter: drop-shadow(0 0 20px rgba(0, 255, 242, 0.3))"
    >
      <!-- Body Outline -->
      <g class="body-outline" opacity="0.3">
        <!-- Head -->
        <circle cx="200" cy="80" r="40" fill="none" stroke="currentColor" stroke-width="2" class="text-neon-cyan/40" />

        <!-- Torso -->
        <path
          d="M 160 120 L 160 280 Q 160 300 180 300 L 220 300 Q 240 300 240 280 L 240 120"
          fill="none"
          stroke="currentColor"
          stroke-width="2"
          class="text-neon-cyan/40"
        />

        <!-- Arms -->
        <path d="M 160 140 L 120 240 L 120 280" fill="none" stroke="currentColor" stroke-width="2" class="text-neon-cyan/40" />
        <path d="M 240 140 L 280 240 L 280 280" fill="none" stroke="currentColor" stroke-width="2" class="text-neon-cyan/40" />

        <!-- Legs -->
        <path d="M 180 300 L 180 480" fill="none" stroke="currentColor" stroke-width="2" class="text-neon-cyan/40" />
        <path d="M 220 300 L 220 480" fill="none" stroke="currentColor" stroke-width="2" class="text-neon-cyan/40" />
      </g>

      <!-- Muscle Groups -->
      <g class="muscles">
        <g
          v-for="muscle in muscles"
          :key="muscle.name"
          @click="selectMuscle(muscle.name)"
          @mouseenter="hoveredMuscle = muscle.name"
          @mouseleave="hoveredMuscle = null"
          class="muscle-group cursor-pointer"
        >
          <circle
            :cx="muscle.cx"
            :cy="muscle.cy"
            :r="selectedMuscle === muscle.name ? '35' : hoveredMuscle === muscle.name ? '32' : '28'"
            :fill="selectedMuscle === muscle.name ? 'url(#gradient-magenta)' : hoveredMuscle === muscle.name ? 'url(#gradient-cyan-hover)' : 'url(#gradient-cyan)'"
            :class="{
              'animate-pulse-neon': selectedMuscle === muscle.name,
              'muscle-hover': hoveredMuscle === muscle.name
            }"
            class="transition-all duration-300"
          />
          <text
            :x="muscle.cx"
            :y="muscle.cy"
            text-anchor="middle"
            dominant-baseline="middle"
            class="font-mono text-xs font-semibold pointer-events-none select-none"
            :class="selectedMuscle === muscle.name ? 'fill-lab-dark' : 'fill-lab-darker'"
          >
            {{ muscle.label }}
          </text>
        </g>
      </g>

      <!-- Gradients -->
      <defs>
        <radialGradient id="gradient-cyan">
          <stop offset="0%" style="stop-color:#00fff2;stop-opacity:0.6" />
          <stop offset="100%" style="stop-color:#00fff2;stop-opacity:0.2" />
        </radialGradient>
        <radialGradient id="gradient-cyan-hover">
          <stop offset="0%" style="stop-color:#00fff2;stop-opacity:0.8" />
          <stop offset="100%" style="stop-color:#00fff2;stop-opacity:0.4" />
        </radialGradient>
        <radialGradient id="gradient-magenta">
          <stop offset="0%" style="stop-color:#ff006e;stop-opacity:0.9" />
          <stop offset="100%" style="stop-color:#ff006e;stop-opacity:0.5" />
        </radialGradient>
      </defs>
    </svg>

    <!-- Selected Muscle Display -->
    <div v-if="hoveredMuscle && !selectedMuscle" class="text-center mt-4 font-mono text-sm text-neon-cyan/70">
      <span class="text-neon-cyan">{{ muscles.find(m => m.name === hoveredMuscle)?.label }}</span>
      <span class="ml-2 text-neon-cyan/50">// Click to analyze</span>
    </div>
  </div>
</template>

<style scoped>
.muscle-group {
  transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
}

.muscle-hover circle {
  filter: drop-shadow(0 0 10px rgba(0, 255, 242, 0.8));
}

.muscle-group:active circle {
  transform: scale(0.95);
}
</style>
