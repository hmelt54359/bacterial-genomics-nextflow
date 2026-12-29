# Bacterial genomics pipeline

Nextflow pipeline for paired-end Illumina reads from bacterial isolates.

Steps: FastQC (raw reads), fastp (trimming), SPAdes (assembly), Bakta (annotation), AMRFinderPlus (resistance genes), QUAST (assembly quality), MultiQC (combined report).

## Requirements

- Nextflow and conda
- A Bakta database
- An AMRFinderPlus database

## Usage

```bash
nextflow run main.nf \
    --reads 'data/*_{1,2}.fastq' \
    --bakta_db /path/to/bakta/db \
    --amrfinder_db /path/to/amrfinderplus/data/latest \
    --organism Salmonella
```

`--organism` is optional. Leave it out if your species is not supported by AMRFinderPlus. To list supported names, run `amrfinder -l`.

All samples in one run get the same `--organism`, so run different species separately.

## QUAST on Apple Silicon

Bioconda has no Apple Silicon build of QUAST. Build an Intel environment once (runs through Rosetta):

```bash
CONDA_SUBDIR=osx-64 conda create -p ~/conda-envs/quast -c conda-forge -c bioconda quast=5.3.0 python=3.9
```

Then add `--quast_env ~/conda-envs/quast` to the run command.

Results are written to `results/`, with one folder per tool.