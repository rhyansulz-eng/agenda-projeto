<template>
  <q-page class="agenda-page q-pa-md">

    <div class="header-area q-mb-xl">
      <div class="header-accent"></div>
      <div>
        <div class="titulo">Minha Agenda</div>
        <div class="subtitulo">{{ tasks.length }} compromisso{{ tasks.length !== 1 ? 's' : '' }} registrado{{ tasks.length !== 1 ? 's' : '' }}</div>
      </div>
      <q-btn label="+ Nova tarefa" class="add-btn" unelevated @click="openNew"/>
    </div>

    <TaskDialog
        :showDialog="showDialog"
        :newTask="newTask"
        :isEditing="isEditing"
        @update:showDialog="showDialog = $event"
        @update:newTask="newTask = $event"
        @save="saveTask"
    />

    <TaskCard
      v-for="(task, index) in tasks"
      :key="index"
      :task="task"
      @remove="removeTask"
      @edit="openEdit"
    />

  </q-page>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import axios from 'axios'
import { useQuasar } from 'quasar'
import TaskDialog from 'components/TaskDialog.vue'
import TaskCard from 'components/TaskCard.vue'

const showDialog = ref(false)
const isEditing = ref(false)
const editingId = ref(null)
const tasks = ref([])
const API = 'http://localhost:3000/tasks'

const newTask = ref({
  text: '',
  date: '',
  time: '',
  notify: false,
  notes: ''
})

onMounted(async () => {
  const res = await axios.get(API)
  tasks.value = res.data
})

const $q = useQuasar()

async function saveTask() {
  try {
    if (newTask.value.text.trim() !== '') {
      let dateTime = null
      if (newTask.value.date && newTask.value.time) {
        dateTime = new Date(`${newTask.value.date}T${newTask.value.time}`)
      }
      if (isEditing.value) {
        await axios.put(`${API}/${editingId.value}`, {
          text: newTask.value.text,
          date: dateTime,
          notify: newTask.value.notify,
          notes: newTask.value.notes
        })
        $q.notify({ type: 'positive', message: 'Tarefa atualizada com sucesso!' })
      } else {
        await axios.post(API, {
          text: newTask.value.text,
          date: dateTime,
          notify: newTask.value.notify,
          notes: newTask.value.notes
        })
        $q.notify({ type: 'positive', message: 'Nova tarefa adicionada com sucesso!' })
      }
      const res = await axios.get(API)
      tasks.value = res.data
      newTask.value = { text: '', date: '', time: '', notify: false, notes: '' }
      isEditing.value = false
      editingId.value = null
      showDialog.value = false
    }
  } catch (err) {
    console.error("Erro ao salvar tarefa:", err)
    $q.notify({ type: 'negative', message: 'Erro ao salvar tarefa no servidor' })
  }
}

function openNew() {
  isEditing.value = false
  editingId.value = null
  newTask.value = { text: '', date: '', time: '', notify: false, notes: '' }
  showDialog.value = true
}

async function openEdit(task) {
  isEditing.value = true
  editingId.value = task.id
  let dateStr = ''
  let timeStr = ''
  if (task.date) {
    const date = new Date(task.date)
    dateStr = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
    timeStr = `${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`
  }
  newTask.value = {
    text: task.text,
    date: dateStr,
    time: timeStr,
    notify: task.notify,
    notes: task.notes || ''
  }
  showDialog.value = true
}

async function removeTask(id) {
  $q.dialog({
    title: 'Confirmar exclusão',
    message: 'Tem certeza que deseja excluir esta tarefa?',
    cancel: { label: 'Cancelar', color: 'grey', flat: true },
    ok: { label: 'Excluir', color: 'red' },
    persistent: true
  }).onOk(async () => {
    await axios.delete(`${API}/${id}`)
    const res = await axios.get(API)
    tasks.value = res.data
    $q.notify({ type: 'negative', message: 'Tarefa excluída!' })
  })
}
</script>

<style>
@import url('https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=DM+Mono&display=swap');

.agenda-page { font-family: 'DM Sans', sans-serif; }
.header-area { display: flex; align-items: center; gap: 16px; padding-top: 24px; }
.header-accent { width: 6px; height: 48px; background: var(--q-primary); border-radius: 4px; flex-shrink: 0; }
.titulo { font-size: 28px; font-weight: 700; color: black; line-height: 1.1; }
.subtitulo { font-size: 13px; color: grey; margin-top: 2px; }
.add-btn { margin-left: auto; background: var(--q-primary); color: white; font-weight: 600; border-radius: 10px; padding: 8px 20px; font-family: 'DM Sans', sans-serif; }
.dialog-card { min-width: 420px; border-radius: 16px !important; font-family: 'DM Sans', sans-serif; }
.dialog-header { background: #f0f4ff; padding: 20px 24px 16px; }
.dialog-title { font-size: 18px; font-weight: 700; color: #1a1a2e; }
.save-btn { background: var(--q-primary); color: white; font-weight: 600; border-radius: 8px; font-family: 'DM Sans', sans-serif; }
.task-card { background: white; border-radius: 14px; padding: 18px 20px; display: flex; align-items: flex-start; justify-content: space-between; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.20); border: 1px solid rgb(185, 188, 192); margin-top: 12px; }
.task-date { font-size: 13px; color: #7c8db0; display: flex; align-items: center; line-height: 1; }
.task-notes { margin-top: 10px; font-size: 13px; color: black; border-left: 4px solid var(--q-primary); border-radius: 6px; padding: 8px 12px; white-space: pre-wrap; }
</style>