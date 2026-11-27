.RECIPEPREFIX = >
all: rebuild

rebuild:
> sh tools/rebuild.sh

survey:
> sh tools/survey.sh

clean:
> rm -f ../work/banks-jts/prg*_auto.s ../work/banks-jts/prg*_auto.o ../work/banks-jts/prg*_auto.bin ../work/banks-jts/prg*.entries ../work/banks-jts/fixed_entries.txt ../work/banks-jts/bank7_entries.txt ../work/rebuilt-jts.nes ../work/rebuild-jts.log
