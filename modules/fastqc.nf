process FASTQC {
    
    publishDir "${params.outdir}/fastqc", mode: 'copy'
    
    conda "${projectDir}/envs/fastqc.yml"

    input:
    tuple val(sample_id), path(reads)

    output:
    tuple val(sample_id), path("*.html"), emit: html
    tuple val(sample_id), path("*.zip"), emit: zip

    script:
    """
    fastqc ${reads}
    """
}