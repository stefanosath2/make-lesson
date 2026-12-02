# Generate summary table
results.txt : testzipf.py isles.dat abyss.dat last.dat
	python3 $^ > $@ 

# Count words
.PHONY : dats
dats : isles.dat abyss.dat last.dat

isles.dat : countwords.py books/isles.txt
	python3 $^ $@ 

abyss.dat : countwords.py books/abyss.txt
	python3 $^ $@

last.dat : countwords.py books/last.txt
	python3 $^ $@ 

# Clean output files
.PHONY : clean
clean :
	rm -f *.dat
	rm -f results.txt
