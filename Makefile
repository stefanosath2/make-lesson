# Generate summary table
results.txt : testzipf.py isles.dat abyss.dat last.dat
	python3 $^ > $@ 

# Count words
.PHONY : dats
dats : isles.dat abyss.dat last.dat

%.dat : countwords.py books/%.txt
	python3 $^ $@ 

# Clean output files
.PHONY : clean
clean :
	rm -f *.dat
	rm -f results.txt
