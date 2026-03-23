<template>
  <q-page class="q-pa-md">

    <div class="text-h4 q-mb-md">Minha Agenda</div>

    <div class="row q-col-gutter-md">

      <div class="col-8">
        <q-input
          v-model="newTask"
          label="Nova tarefa"
          outlined
          dense
        />
      </div>

      <div class="col-4">
        <q-btn
          label="Adicionar"
          color="primary"
          class="full-width"
          @click="addTask"
        />
      </div>

    </div>


    <q-list bordered class="q-mt-lg">

      <q-item
        v-for="(task, index) in tasks"
        :key="index"
      >

        <q-item-section>
          {{ task.text }}
        </q-item-section>

        <q-item-section side>
          <q-btn
            icon="delete"
            color="red"
            flat
            @click="removeTask(task.id)"
          />
        </q-item-section>

      </q-item>

    </q-list>

  </q-page>
</template>



<script setup>

import { ref, onMounted } from 'vue'
import axios from 'axios'

const newTask = ref('')
const tasks = ref([])

const API = 'http://localhost:3000/tasks'


onMounted(async () => {
  const res = await axios.get(API)
  tasks.value = res.data
})


async function addTask() {

  if (newTask.value.trim() !== '') {

    await axios.post(API, {
      task: newTask.value
    })

    const res = await axios.get(API)
    tasks.value = res.data

    newTask.value = ''
  }

}


async function removeTask(id) {

  await axios.delete(`${API}/${id}`)

  const res = await axios.get(API)
  tasks.value = res.data

}

</script>
