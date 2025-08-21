require('dotenv').config();
const express = require('express')
const app = express()
const citiesRouter = require('./routes/citiesRouter')
const port = process.env.PORT

app.use(express.json())

app.use('/cities', citiesRouter)



app.listen(port, () => {
    console.log(`Il server è in ascolto su http://localhost:${port}`)
})