include config.mk

DAT_FILES = results/abyss.dat results/isles.dat results/last.dat results/sierra.dat

# Generate summary table
.PHONY : all
all : results/results.txt

results/results.txt : $(ZIPF_SRC) $(DAT_FILES) 
	$(LANGUAGE) $^ > $@ 

# Count words
.PHONY : dats
dats : $(DAT_FILES) 

results/%.dat : $(COUNT_SRC) data/%.txt
	$(LANGUAGE) $^ $@ 

# Clean output files
.PHONY : clean
clean :
	rm -f results/*.dat
	rm -f results/results.txt

# Display help information for key targets
.PHONY : help
help :
	@echo "results	: Generate Zipf summary table."
	@echo "dats	: Count words in text files."
	@echo "clean 	: Remove auto-generated files."

