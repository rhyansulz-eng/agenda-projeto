<template>
  <q-page class="q-pa-md" style="background-color:steelblue;">


    <div class="text-h4 q-mb-md" align="center" style="color: white;">Minha Agenda</div>

    <!-- Botao Add Tarefa-->
    <div class="botaoAddTarefa" align="center">
    <q-btn
      label="Adicionar nova tarefa"
      color="primary"
      @click="showDialog = true"
      />
    </div>

    <!-- Popup-->
    <div class="popup">
      <q-dialog v-model="showDialog">
        <q-card style="min-width: 400px;">

          <q-card-section>
            <div class="text-h6" align="center">
              {{ isEditing ? 'Editar tarefa' : 'Nova Tarefa' }}
            </div>
          </q-card-section>

          <q-card-section>
            <q-input v-model="newTask.text" label="Nome do compromisso" outlined dense />
            <q-input v-model="newTask.date" label="Data" type="date" outlined dense class="q-mt-md" />
            <q-input v-model="newTask.time" label="Hora" type="time" outlined dense class="q-mt-md" />
            <q-toggle v-model="newTask.notify" label="Notificar?" class="q-mt-md" />
            <q-input v-model="newTask.notes" label="Observações (opcional)" type="textarea" outlined dense class="q-mt-md" />
          </q-card-section>

          <q-card-actions>
            <q-btn flat label="Cancelar" color="red" v-close-popup />
            <q-btn :label="isEditing ? 'Atualizar' : 'Salvar' " color="primary" @click="saveTask"/>
          </q-card-actions>

        </q-card>
      </q-dialog>
    </div>

    <!-- Lista de Tarefas-->
    <div class="listaTarefas" align="center">
      <q-list bordered class="q-mt-lg" style="max-width: 400px; background-color: white; border-radius: 10px;">
        <q-item v-for="(task, index) in tasks" :key="index">
          <q-item-section>
            <div><b>{{ task.text }}</b></div>
            <div v-if="task.date">📅 {{ formatDate(task.date) }}</div>
            <div v-if="task.notify">🔔 Notificação ativada</div>
            <div v-if="task.notes">📝 {{ task.notes }}</div>
          </q-item-section>

          <q-item-section side>
            <q-btn icon="delete" color="red" flat @click="removeTask(task.id)"/>
            <q-btn icon="edit" color="blue" flat @click="openEdit(task)"/>
          </q-item-section>
        </q-item>
      </q-list> 
    </div>

  </q-page>
</template>




<script setup>

import { format } from 'date-fns'

function formatDate(dateString) {
  if (!dateString) return ''
  const date = new Date(dateString)
  return format(date, "dd/MM/yyyy 'às' HH:mm") // ← sem conversão UTC
}

import { ref, onMounted } from 'vue'
import axios from 'axios'

const showDialog = ref(false)
const isEditing = ref(false)
const editingId = ref(null)

const newTask = ref({
  text: '',
  date: '',
  time: '',
  notify: false,
  notes: ''
})

const tasks = ref([])

const API = 'http://localhost:3000/tasks'


onMounted(async () => {
  const res = await axios.get(API)
  tasks.value = res.data
})

import { useQuasar } from 'quasar'

const $q = useQuasar()

async function saveTask() {
  try {
    if (newTask.value.text.trim() !== '') {
      //juntar data e hora em formato ISO
      let dateTime = null
      if (newTask.value.date && newTask.value.time) {
        dateTime = new Date(`${newTask.value.date}T${newTask.value.time}`)
      }

      if (isEditing.value) {
        //editar
        await axios.put(`${API}/${editingId.value}`, {
          text: newTask.value.text,
          date: dateTime,
          notify: newTask.value.notify,
          notes: newTask.value.notes
        })
        $q.notify({
          type: 'positive',
          message: 'Tarefa atualizada com sucesso!'
        })
      } else {
        //adicionar
        await axios.post(API, {
          text: newTask.value.text,
          date: dateTime,
          notify: newTask.value.notify,
          notes: newTask.value.notes
        })
        $q.notify({
          type: 'positive',
          message: 'Nova tarefa adicionada com sucesso!'
        })
      }

    const res = await axios.get(API)
    tasks.value = res.data

  //resetar campos
    newTask.value = {text: '', date: '', time: '', notify: false, notes: ''}
    isEditing.value = false
    editingId.value = null
  //fechar popup
    showDialog.value = false
    }
  } catch (err) {
    console.error("Erro ao salvar tarefa:", err)
    $q.notify({
      type: 'negative',
      message: 'Erro ao salvar tarefa no servidor'
    })
  }
}

async function openEdit(task) {
  isEditing.value = true
  editingId.value = task.id

  let dateStr = ''
  let timeStr = ''

  if (task.date) {
    const date = new Date(task.date)
    // Usa hora LOCAL, não UTC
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
  await axios.delete(`${API}/${id}`)
  const res = await axios.get(API)
  tasks.value = res.data
}

</script>
