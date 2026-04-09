<template>
  <div class="task-card">
    <q-list style="width: 100%;">
      <q-item>
        <q-item-section>
          <div class="row items-center q-gutter-sm">
            <b style="font-size:x-large;">{{ task.text }}</b>
            <q-icon :name="task.notify ? 'notifications_active' : 'notifications_off'" 
            :color="task.notify ? 'orange' : 'grey'"
            size="20px"/>
          </div>
          <div v-if="task.date" class="task-date">
            <q-icon name="schedule" size="14px" class="q-mr-xs" style="vertical-align: middle" />
            {{ formatDate(task.date) }}
          </div>
          <div v-if="task.notes" class="task-notes">{{ task.notes }}</div>
        </q-item-section>

        <q-item-section side>
          <q-btn icon="delete_outline" flat round dense color="red-4" @click="$emit('remove', task.id)"/>
          <q-btn icon="edit" flat round dense color="blue-6" @click="$emit('edit', task)"/>
        </q-item-section>
      </q-item>
    </q-list>
  </div>
</template>

<script setup>
import { format } from 'date-fns'

defineProps({
  task: { type: Object, required: true }
})

defineEmits(['remove', 'edit'])

function formatDate(dateString) {
  if (!dateString) return ''
  const date = new Date(dateString)
  return format(date, "dd/MM/yyyy '-' HH:mm")
}
</script>