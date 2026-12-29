process FASTP{
    
    publishDir "${params.outdir}/fastp", mode: 'copy'
    
    conda "${projectDir}/envs/fastp.yml"
    
    input:
    tuple val(sample_id), path(reads)

    output:
    tuple val(sample_id), path("${sample_id}_trimmed_*.fq.gz"), emit: reads
    tuple val(sample_id), path("*.html"), emit: html
    tuple val(sample_id), path("*.json"), emit: json

    script:
    """
    fastp \
        -i ${reads[0]} \
        -I ${reads[1]} \
        -o ${sample_id}_trimmed_1.fq.gz \
        -O ${sample_id}_trimmed_2.fq.gz \
        -h ${sample_id}_fastp.html \
        -j ${sample_id}_fastp.json
    """
}