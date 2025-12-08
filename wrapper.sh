#!/bin/bash

log_dir=scratch365/$(whoami)/prac_submit
mkdir -p $log_dir

hero=(batman superman hulk ironman thor)
color=(black red blue yellow purple)
power=(skill flying strength suit thunder)

for subj in {0..4}; do
    qsub -o $log_dir/$hero.out -N subj${subj}${hero[$subj]} job.sh $hero[$subj] $color[$subj] $power[$subj]
done




    
