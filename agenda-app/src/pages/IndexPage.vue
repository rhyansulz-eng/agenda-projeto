<template>
  <q-page class="q-pa-md">

    <div class="text-h4 q-mb-md">Minha Agenda</div>

    <!-- Botao Add Tarefa-->
    <div class="botaoAddTarefa">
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
            <div class="text-h6" align="center">Nova Tarefa</div>
          </q-card-section>

          <q-card-section>
            <q-input v-model="newTask.text" label="Nome do compromisso" outlined dense />
            <q-input v-model="newTask.date" label="Data" type="date" outlined dense class="q-mt-md" />
            <q-input v-model="newTask.time" label="Hora" type="time" outlined dense class="q-mt-md" />
            <q-toggle v-model="newTask.notify" label="Notificar?" class="q-mt-md" />
            <q-input v-model="newTask.notes" label="Observações (opcional)" type="textarea" outlined dense class="q-mt-md" />
          </q-card-section>

          <q-card-actions align="right">
            <q-btn flat label="Cancelar" color="red" v-close-popup />
            <q-btn label="Salvar" color="primary" @click="addTask"/>
          </q-card-actions>

        </q-card>
      </q-dialog>
    </div>

    <!-- Lista de Tarefas-->
    <div class="listaTarefas">
      <q-list bordered class="q-mt-lg">
        <q-item v-for="(task, index) in tasks" :key="index">
          <q-item-section>
            <div><b>{{ task.text }}</b></div>
            <div v-if="task.date">📅 {{ formatDate(task.date) }}</div>
            <div v-if="task.notify">🔔 Notificação ativada</div>
            <div v-if="task.notes">📝 {{ task.notes }}</div>
          </q-item-section>

          <q-item-section side>
            <q-btn icon="delete" color="red" flat @click="removeTask(task.id)"/>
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
  return format(new Date(dateString), "dd/MM/yyyy 'às' HH:mm")
}

import { ref, onMounted } from 'vue'
import axios from 'axios'

const showDialog = ref(false)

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


async function addTask() {
  try {
    if (newTask.value.text.trim() !== '') {
      //juntar data e hora em formato ISO
      let dateTime = null
      if (newTask.value.date && newTask.value.time) {
        dateTime = new Date(`${newTask.value.date}T${newTask.value.time}`)
      }

    await axios.post(API, {
      text: newTask.value.text,
      date: dateTime,
      notify: newTask.value.notify,
      notes: newTask.value.notes
    })

    const res = await axios.get(API)
    tasks.value = res.data

  //resetar campos
    newTask.value = {text: '', date: '', time: '', notify: false, notes: ''}
  //fechar popup
    showDialog.value = false
    }
  } catch (err) {
    console.error("Erro ao salvar tarefa:", err)
  }
}

async function removeTask(id) {
  await axios.delete(`${API}/${id}`)
  const res = await axios.get(API)
  tasks.value = res.data
}

</script>
