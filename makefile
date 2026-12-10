
all: README.md

README.md: guessinggame.sh FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Date and time: $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@echo "" >> README.md
	@echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md

FORCE:

.PHONY: all FORCE

