#!/bin/bash

mkdir subjects

cd subjects

for top_folder in {1..5}; do
	mkdir sub-$top_folder
	cd sub-$top_folder
	for mid_folder in {a..c}; do
		mkdir ses-$mid_folder
		cd ses-$mid_folder
		for int in {1..4}; do
			touch sub-${top_folder}_ses-${mid_folder}_file-${int}_foo.txt
		done
		cd ..
	done
	cd ..
done

