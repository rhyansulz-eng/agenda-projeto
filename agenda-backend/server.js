const express = require("express")
const cors = require("cors")

const { PrismaClient } = require("@prisma/client")

const prisma = new PrismaClient()

const app = express()

app.use(cors())
app.use(express.json())


// GET tarefas
app.get("/tasks", async (req, res) => {

  const tasks = await prisma.task.findMany()

  res.json(tasks)

})


// POST tarefa
app.post("/tasks", async (req, res) => {

  const { task } = req.body

  const newTask = await prisma.task.create({
    data: {
      text: task
    }
  })

  res.json(newTask)

})


// DELETE tarefa
app.delete("/tasks/:id", async (req, res) => {

  const id = Number(req.params.id)

  await prisma.task.delete({
    where: {
      id: id
    }
  })

  res.json({ ok: true })

})


app.listen(3000, () => {
  console.log("Servidor rodando na porta 3000")
})