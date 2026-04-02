const { PrismaClient } = require("@prisma/client")
const prisma = new PrismaClient()

async function getTasks() {
  return prisma.task.findMany()
}

async function createTask(data) {
  return prisma.task.create({
    data: {
      ...data,
      date: data.date ? new Date(data.date) : null
    }
  })
}

async function updateTask(id, data) {
  return prisma.task.update({ where: { id }, data })
}

async function deleteTask(id) {
  return prisma.task.delete({ where: { id } })
}

module.exports = { getTasks, createTask, updateTask, deleteTask }