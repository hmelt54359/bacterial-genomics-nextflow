nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc.nf'
include { FASTP } from './modules/fastp.nf'
include { SPADES } from './modules/spades.nf'
include { BAKTA } from './modules/bakta'
include { AMRFINDER } from './modules/amrfinder'
include { QUAST } from './modules/quast'
include { MULTIQC } from './modules/multiqc'

workflow {
    if (!params.reads) {
        error "Please provide paired reads using --reads"
    }
    if (!params.bakta_db) {
        error "Please provide a Bakta database path using --bakta_db"
    }
    if (!params.amrfinder_db) {
        error "Please provide an AMRFinder database path using --amrfinder_db"
    }
    
    reads_ch = Channel.fromFilePairs(params.reads, checkIfExists: true)

    FASTQC(reads_ch)
    FASTP(reads_ch)
    SPADES(FASTP.out.reads)
    BAKTA(SPADES.out.contigs)
    AMRFINDER(SPADES.out.contigs)
    QUAST(SPADES.out.contigs)

    // gather every report so MultiQC runs once, after all samples finish
    multiqc_ch = FASTQC.out.zip.map { id, files -> files }
        .mix(
            FASTP.out.json.map { id, file -> file },
            QUAST.out.report.map { id, dir -> dir },
            BAKTA.out.annotation.map { id, dir -> dir }
        )
        .flatten()
        .collect()

    MULTIQC(multiqc_ch)
}