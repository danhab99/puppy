package main

import (
	"bufio"
	"flag"
	"log"
	"os"
	"os/exec"
	"regexp"
	"sync"
)

func main() {
	log.SetFlags(log.Lmicroseconds | log.Ldate)

	runMultiple := flag.Bool("run-multiple", false, "Run this command multiple times for multiple log msgs")
	regex := flag.String("regex", "", "the regex to listen for")
	command := flag.String("command", "", "command to run when regex is detected")

	flag.Parse()

	if *regex == "" || *command == "" {
		flag.PrintDefaults()
		return
	}

	r, err := regexp.Compile(*regex)
	if err != nil {
		panic(err)
	}

	stdin := bufio.NewScanner(os.Stdin)
	var runningMutex sync.Mutex

	for {
		line := stdin.Text()

		if r.Match([]byte(line)) {
			if !(*runMultiple) && runningMutex.TryLock() {
				command := exec.Command("sh", "-c", *command)
				command.Start()
				log.Println("Running command")
			}
		}
	}
}
