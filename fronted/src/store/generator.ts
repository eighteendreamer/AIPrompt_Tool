import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { GenerationHistory } from '@/api/generator'

export const useGeneratorStore = defineStore('generator', () => {
  const loading = ref(false)
  const currentGeneration = ref<GenerationHistory | null>(null)

  // 设置加载状态
  function setLoading(value: boolean) {
    loading.value = value
  }

  // 设置当前生成结果
  function setCurrentGeneration(data: GenerationHistory | null) {
    currentGeneration.value = data
  }

  return {
    loading,
    currentGeneration,
    setLoading,
    setCurrentGeneration
  }
})
