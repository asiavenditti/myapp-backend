const express = require('express')
const router = express.Router()
const connection = require('../database/connection')

// INDEX

router.get('/', (req, res) => {

    const sql = 'SELECT * FROM cities'

    connection.query(sql, (err, result) => {
        if (err) {
            return res.status(500).json({
                error: true,
                message: err.message
            })
        }
        res.json(result)
        console.log(result)
    })
})

module.exports = router