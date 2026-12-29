process SPADES{
    
    publishDir "${params.outdir}/spades", mode: 'copy'
    
    conda "${projectDir}/envs/spades.yml"

    input:
    tuple val(sample_id), path(reads)

    output:
    tuple val(sample_id), path("${sample_id}_contigs.fasta"), emit: contigs

    script:
    """
    spades.py \
    --isolate \
    -1 ${reads[0]} \
    -2 ${reads[1]} \
    -o "${sample_id}_assembly"

    cp ${sample_id}_assembly/contigs.fasta ${sample_id}_contigs.fasta
    """
}