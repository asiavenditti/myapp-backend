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
        const citiesWithImages = result.map(city => {
            return {
                ...city,
                image_url: `https://source.unsplash.com/600x400/?city,${encodeURIComponent(city.city)}`
            }
        });

        res.json(citiesWithImages);
    });
});


// SHOW
router.get('/:id', (req, res) => {
    const id = req.params.id
    const sql = 'SELECT * FROM cities WHERE id = ?'

    connection.query(sql, [id], (err, result) => {
        if (err) {
            return res.status(500).json({
                error: true,
                message: err.message
            })
        }

        if (result.length === 0) {
            return res.status(404).json({
                error: true,
                message: 'Nessuna città trovata'
            })
        }


        const city = result[0]

        const imageUrl = `https://source.unsplash.com/600x400/?city,${encodeURIComponent(city.city_ascii)},${encodeURIComponent(city.country)}`

        const mapUrl = `https://www.google.com/maps?q=${encodeURIComponent(city.city_ascii)}&output=embed`



        res.json({
            ...city,
            image_url: imageUrl,
            map_url: mapUrl
        })
    })
})


module.exports = router