# Bacterial genomics pipeline

Nextflow pipeline for paired-end Illumina reads from bacterial isolates. It takes raw reads to a quality-checked assembly, a genome annotation and a resistance gene report, with one combined QC page.

Steps: FastQC (raw reads), fastp (trimming), SPAdes (assembly, `--isolate` mode), Bakta (annotation), AMRFinderPlus (resistance genes and mutations), QUAST (assembly quality), MultiQC (combined report).

## Requirements

- Nextflow and conda
- A Bakta database
- An AMRFinderPlus database

## Usage

```bash
nextflow run main.nf \
    --reads 'data/*_{1,2}.fastq.gz' \
    --bakta_db /path/to/bakta/db \
    --amrfinder_db /path/to/amrfinderplus/data/latest \
    --organism Escherichia \
    --outdir results/ecoli
```

- `--organism` is optional and only used by AMRFinderPlus, which then also checks species-specific point mutations. To list supported names, run `amrfinder -l`. Leave it out for unsupported species.
- All samples in one run get the same `--organism`, so run different species separately.
- `--outdir` sets where results go (default `results`). Use a different folder for each species or dataset.
- Results are written to the output folder, with one subfolder per tool.

## Example results

The same pipeline, run unchanged on two species from public SRA data.

| Metric | *Salmonella* (SRR22230410) | *E. coli* (SRR15042476) |
|---|---|---|
| Read length | 2 x 151 bp | 2 x 250 bp |
| Reads passing fastp filters | 1.76 M (99.3%) | 1.76 M (94.1%) |
| Adapter-containing reads | 0.4% | 10.5% |
| Q30 bases after filtering | 91.6% | 80.2% |
| Assembly length | 4.98 Mb | 5.18 Mb |
| Contigs (total / 1 kb or longer) | 420 / 70 | 333 / 129 |
| N50 / L50 | 119.2 kb / 14 | 118.2 kb / 15 |
| Largest contig | 336.2 kb | 341.9 kb |
| Coding sequences (Bakta) | 4,674 | 4,912 |
| tRNAs / rRNAs | 112 / 8 | 94 / 9 |
| AMRFinderPlus hits | none | 18 AMR, 1 stress |

Both assemblies are close to the expected genome size for their species (about 5 Mb). The *E. coli* run shows why the trimming and QC steps matter: its reads had far more adapter content and lower base quality than the *Salmonella* run.

## Example Execution

Successful E. coli pipeline execution using Nextflow's resume
functionality. Six completed processes were retrieved from cache,
and MultiQC generated the final report.

![Successful Nextflow E. coli execution](docs/images/nextflow_ecoli_run.png)

### Resistance profile

The *Salmonella* isolate had no acquired resistance genes or resistance point mutations detected.

The *E. coli* isolate (a multidrug-resistant strain from wastewater) carried 12 acquired resistance genes and 6 resistance point mutations:

| Class | Findings |
|---|---|
| Beta-lactam | *bla*CTX-M-55 (extended-spectrum), *bla*TEM-1 |
| Quinolone | *gyrA* S83L and D87N, *parC* S80I, *parE* L416F |
| Aminoglycoside | *aac(3)-IId*, *aadA5*, *aph(3'')-Ib*, *aph(6)-Id* |
| Macrolide / lincosamide | *mph(A)*, *mrx(A)*, *erm(B)* |
| Sulfonamide / trimethoprim | *sul1*, *sul2*, *dfrA17* |
| Other | *marR* S3N, *uhpT* E350Q (fosfomycin), *qacE*delta1 (quaternary ammonium, stress) |

Raw data is not included. Download it from the SRA with the accessions above.

## QUAST on Apple Silicon

Bioconda has no Apple Silicon build of QUAST. Build an Intel environment once (runs through Rosetta):

```bash
CONDA_SUBDIR=osx-64 conda create -p ~/conda-envs/quast -c conda-forge -c bioconda quast=5.3.0 python=3.9
```

Then add `--quast_env ~/conda-envs/quast` to the run command. On Linux this is not needed, because `envs/quast.yml` is used automatically.

## Troubleshooting

On macOS, conda environments built with hard links can fail with `Library not loaded` errors (seen with fastp). Running with `CONDA_ALWAYS_COPY=true` in front of the `nextflow` command fixes it.