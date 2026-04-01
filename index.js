import express from "express";

const app  = express();

const PORT =  process.env.PORT ? +process.env.PORT : 8000;

app.get('/', (req,res)=>{
    res.status(200).json({status:"Success", message: "Hello from express server"})
})

app.get('/health', (req,res) =>{res.json({message:"I am healthy"})});

app.listen(PORT, ()=> console.log(`Server is running on PORT ${PORT}`));