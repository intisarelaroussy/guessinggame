.PHONY: all
all:
	echo "# Guessing Game" > README.md
	echo "Date and time: $$(date)" >> README.md
	echo "Number of lines: $$(wc -l < guessinggame.sh)" >> README.md
