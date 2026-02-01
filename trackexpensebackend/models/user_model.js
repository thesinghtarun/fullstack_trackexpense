const mongoose=require('mongoose')

const userSchema=new mongoose.Schema({
    name:{type:String,required:true},
    email:{type:String,required:true,unique:true},
    password:{type:String,required:true},
    firebase_uid:{type:String,required:true},
    phone:{type:String,default:""},
    profilePic:{type:String,default:""}
},{timestamps:true})


const USER=mongoose.model("USER",userSchema)

module.exports={USER}