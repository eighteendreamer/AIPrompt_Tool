<template>
  <n-modal v-if="showModal" v-model:show="showModal" preset="card" title="📜 生成历史" style="width: 70%; max-height: 80vh;" @close="handleClose">
    <n-space vertical :size="16" style="height: 100%;">
      <n-space>
        <n-input v-model:value="searchKeyword" placeholder="搜索项目名称" clearable style="width: 200px;" />
        <n-button @click="handleSearch">搜索</n-button>
      </n-space>

      <n-data-table
        :columns="columns"
        :data="historyList"
        :loading="loading"
        :pagination="pagination"
        :scroll-x="800"
        @update:page="handlePageChange"
        style="flex: 1; overflow-y: auto;"
      />
    </n-space>

    <n-modal v-model:show="showDetail" preset="card" title="历史详情" style="width: 80%; max-height: 80vh;" :content-style="{ padding: '16px' }">
      <div v-if="currentDetail" style="height: calc(80vh - 140px); overflow: hidden;">
        <n-tabs type="line" :tabs-padding="20">
          <n-tab-pane name="prompt" tab="项目提示词">
            <div style="height: calc(80vh - 200px); overflow: auto; padding-right: 8px;">
              <n-code :code="currentDetail.promptContent" language="markdown" word-wrap />
            </div>
          </n-tab-pane>
          <n-tab-pane v-if="currentDetail.ddlContent" name="ddl" tab="DDL">
            <div style="height: calc(80vh - 200px); overflow: auto; padding-right: 8px;">
              <n-code :code="currentDetail.ddlContent" language="sql" word-wrap />
            </div>
          </n-tab-pane>
          <n-tab-pane v-if="currentDetail.apiDocContent" name="api" tab="API 文档">
            <div style="height: calc(80vh - 200px); overflow: auto; padding-right: 8px;">
              <n-code :code="currentDetail.apiDocContent" language="markdown" word-wrap />
            </div>
          </n-tab-pane>
        </n-tabs>
      </div>
    </n-modal>
  </n-modal>
</template>

<script setup lang="ts">
import { ref, h, watch } from 'vue'
import {
  NButton,
  NSpace,
  NInput,
  NDataTable,
  NModal,
  NTabs,
  NTabPane,
  NCode,
  useMessage,
  useDialog
} from 'naive-ui'
import { getUserHistory, searchHistory, deleteHistory, getHistoryDetail } from '@/api/history'
import { formatDateTime } from '@/utils/common'
import type { GenerationHistoryResponse } from '@/api/history'
import type { DataTableColumns } from 'naive-ui'

const message = useMessage()
const dialog = useDialog()

const props = defineProps<{
  show: boolean
}>()

const emit = defineEmits<{
  'update:show': [boolean]
}>()

const showModal = ref(false)

// 当 show prop 变化时，同步 showModal
watch(
  () => props.show,
  (newVal) => {
    if (newVal) {
      showModal.value = true
      // 弹窗打开时加载数据
      fetchHistory()
    }
  }
)

const loading = ref(false)
const searchKeyword = ref('')
const historyList = ref<GenerationHistoryResponse[]>([])
const showDetail = ref(false)
const currentDetail = ref<GenerationHistoryResponse | null>(null)

const pagination = ref({
  page: 1,
  pageSize: 10,
  itemCount: 0,
  showSizePicker: true,
  pageSizes: [10, 20, 50]
})

const columns: DataTableColumns<GenerationHistoryResponse> = [
  { title: '项目名称', key: 'projectName' },
  { title: '项目描述', key: 'projectDescription', ellipsis: { tooltip: true } },
  {
    title: '生成状态',
    key: 'generationStatus',
    render: (row) => {
      const statusMap: Record<string, string> = {
        pending: '待生成',
        processing: '生成中',
        success: '成功',
        failed: '失败'
      }
      return statusMap[row.generationStatus] || row.generationStatus
    }
  },
  {
    title: '创建时间',
    key: 'createTime',
    render: (row) => formatDateTime(row.createTime)
  },
  {
    title: '操作',
    key: 'actions',
    render: (row) => {
      return h(NSpace, null, {
        default: () => [
          h(
            NButton,
            {
              size: 'small',
              onClick: () => handleViewDetail(row.id)
            },
            { default: () => '查看' }
          ),
          h(
            NButton,
            {
              size: 'small',
              type: 'error',
              onClick: () => handleDelete(row.id)
            },
            { default: () => '删除' }
          )
        ]
      })
    }
  }
]

async function fetchHistory() {
  try {
    loading.value = true
    const result = await getUserHistory(pagination.value.page, pagination.value.pageSize)
    historyList.value = result.records
    pagination.value.itemCount = result.total
  } catch (error: any) {
    message.error(error.message || '获取历史记录失败')
  } finally {
    loading.value = false
  }
}

async function handleSearch() {
  if (!searchKeyword.value) {
    await fetchHistory()
    return
  }

  try {
    loading.value = true
    const result = await searchHistory(searchKeyword.value, pagination.value.page, pagination.value.pageSize)
    historyList.value = result.records
    pagination.value.itemCount = result.total
  } catch (error: any) {
    message.error(error.message || '搜索失败')
  } finally {
    loading.value = false
  }
}

async function handleViewDetail(id: number) {
  try {
    currentDetail.value = await getHistoryDetail(id)
    showDetail.value = true
  } catch (error: any) {
    message.error(error.message || '获取详情失败')
  }
}

function handleDelete(id: number) {
  dialog.warning({
    title: '\u786e\u8ba4\u5220\u9664',
    content: '\u786e\u5b9a\u8981\u5220\u9664\u8fd9\u6761\u5386\u53f2\u8bb0\u5f55\u5417\uff1f',
    positiveText: '\u786e\u5b9a',
    negativeText: '\u53d6\u6d88',
    onPositiveClick: async () => {
      try {
        await deleteHistory(id)
        message.success('\u5220\u9664\u6210\u529f')
        await fetchHistory()
      } catch (error: any) {
        message.error(error.message || '\u5220\u9664\u5931\u8d25')
      }
    }
  })
}

async function handlePageChange(page: number) {
  pagination.value.page = page
  await fetchHistory()
}

function handleClose() {
  showModal.value = false
  emit('update:show', false)
}

// 暴露刷新方法给父组件
defineExpose({
  refreshHistory: fetchHistory
})
</script>
