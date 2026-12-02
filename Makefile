# Generate summary table
results.txt : isles.dat abyss.dat last.dat
	python3 testzipf.py isles.dat abyss.dat last.dat > results.txt

# Count words
.PHONY : dats
dats : isles.dat abyss.dat last.dat

isles.dat : books/isles.txt
	python3 countwords.py books/isles.txt isles.dat

abyss.dat : books/abyss.txt
	python3 countwords.py books/abyss.txt abyss.dat

last.dat : books/last.txt
	python3 countwords.py books/last.txt last.dat

# Clean output files
.PHONY : clean
clean :
	rm -f *.dat
	rm -f results.txt
