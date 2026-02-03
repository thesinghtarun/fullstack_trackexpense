const express=require('express')
const chalk=require('chalk')
const app=express()
const cors=require('cors')
const mongoose=require('mongoose')
const controller=require('./controller/app_controller')

app.use(express.json())
app.use(cors())


app.post('/signup',controller.signUp)
app.post('/signin',controller.signIn)
app.post('/update-user',controller.updateUser)


mongoose.connect('mongodb://localhost:27017/trackexpense')
.then(()=>{
    console.log(chalk.blue("MONGODB CONNECTED"))
    app.listen(3000,()=>console.log(chalk.green("Listening on port 3000")))
})
.catch((e)=>console.log(chalk.gray(e)))