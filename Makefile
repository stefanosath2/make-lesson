include config.mk

# Generate summary table
.PHONY : results
results : results.txt

results.txt : $(ZIPF_SRC) isles.dat abyss.dat last.dat
	$(LANGUAGE) $^ > $@ 

# Count words
.PHONY : dats
dats : isles.dat abyss.dat last.dat

%.dat : $(COUNT_SRC) books/%.txt
	$(LANGUAGE) $^ $@ 

# Clean output files
.PHONY : clean
clean :
	rm -f *.dat
	rm -f results.txt

# Display help information for key targets
.PHONY : help
help :
	@echo "results	: Generate Zipf summary table."
	@echo "dats	: Count words in text files."
	@echo "clean 	: Remove auto-generated files."

