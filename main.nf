nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc.nf'
include { FASTP } from './modules/fastp.nf'
include { SPADES } from './modules/spades.nf'

workflow {

    reads_ch = Channel.fromFilePairs(params.reads)

    FASTQC(reads_ch)
    FASTP(reads_ch)
    SPADES(FASTP.out.reads)

}