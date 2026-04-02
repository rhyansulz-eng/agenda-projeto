const taskService = require("../services/taskService")

async function getTasks(req, res) {
  const tasks = await taskService.getTasks()
  res.json(tasks)
}

async function createTask(req, res) {
  const { text, date, notify, notes } = req.body
  const newTask = await taskService.createTask({
    text,
    date: date ? new Date(date) : null,
    notify,
    notes
  })
  res.json(newTask)
}

async function updateTask(req, res) {
  const id = Number(req.params.id)
  const { text, date, notify, notes } = req.body
  const updatedTask = await taskService.updateTask(id, {
    text,
    date: date ? new Date(date) : null,
    notify,
    notes
  })
  res.json(updatedTask)
}

async function deleteTask(req, res) {
  const id = Number(req.params.id)
  await taskService.deleteTask(id)
  res.json({ ok: true })
}

module.exports = { getTasks, createTask, updateTask, deleteTask }