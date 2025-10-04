package storage

import (
	"database/sql"
	"fmt"
	"log"
	"os"

	"github.com/joho/godotenv"
	_ "github.com/lib/pq"
)

var db *sql.DB
var err error

func Initdb() {
        loaderr := godotenv.Load()
		if loaderr != nil {
			log.Fatal("Error loading .env file")
		}

		dburl := os.Getenv("DATABASE_URL")

		db, err = sql.Open("postgres", dburl)

		if err != nil {
			log.Fatal("Error while connecting to the database",err)
		}

		db.SetMaxOpenConns(50)
		db.SetMaxIdleConns(20)

		err = db.Ping()

		if err != nil {
			log.Fatal("Error while pinging the database",err)
		}
		fmt.Println("Connected to the database successfully")
}

