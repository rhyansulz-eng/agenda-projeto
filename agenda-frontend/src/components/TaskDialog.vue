<template>
  <q-dialog :model-value="showDialog" @update:model-value="$emit('update:showDialog', $event)">
    <q-card class="dialog-card">

      <q-card-section class="dialog-header">
        <div class="dialog-title">
          {{ isEditing ? 'Editar Tarefa' : 'Nova Tarefa' }}
        </div>
      </q-card-section>

      <q-separator />

      <q-card-section class="q-pt-lg q-px-lg q-pb-none">
        <q-input :model-value="newTask.text" @update:model-value="$emit('update:newTask', { ...newTask, text: $event })" label="Nome do compromisso" outlined dense 
            :rules="[val => !!val || 'Nome é obrigatório']"/>
          <div class="row q-gutter-sm q-mt-sm">
            <q-input :model-value="newTask.date" @update:model-value="$emit('update:newTask', { ...newTask, date: $event })" label="Data" type="date" outlined dense class="col" 
              :rules="[val => !!val || 'Data é obrigatória']"/>
            <q-input :model-value="newTask.time" @update:model-value="$emit('update:newTask', { ...newTask, time: $event })" label="Hora" type="time" outlined dense class="col" 
              :rules="[val => !!val || 'Hora é obrigatória']"/>
          </div>
          <q-toggle :model-value="newTask.notify" @update:model-value="$emit('update:newTask', { ...newTask, notify: $event })" label="Notificar?" color="orange" />
        <q-input :model-value="newTask.notes" @update:model-value="$emit('update:newTask', { ...newTask, notes: $event })" label="Observações (opcional)" type="textarea" outlined dense autogrow class="q-mt-sm"/>
      </q-card-section>

      <q-card-actions align="right" class="q-pa-md">
        <q-btn flat label="Cancelar" color="red" @click="$emit('update:showDialog', false)" />
        <q-btn :label="isEditing ? 'Atualizar' : 'Salvar'" unelevated class="save-btn" @click="$emit('save')"/>
      </q-card-actions>

    </q-card>
  </q-dialog>
</template>

<script setup>
defineProps({
  showDialog: { type: Boolean, required: true },
  newTask: { type: Object, required: true },
  isEditing: { type: Boolean, required: true }
})

defineEmits(['save', 'update:showDialog', 'update:newTask'])
</script>