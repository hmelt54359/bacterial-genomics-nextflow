process BAKTA{
    
    publishDir "${params.outdir}/bakta", mode: 'copy'
    
    conda "${projectDir}/envs/bakta.yml"

    input:
    tuple val(sample_id), path(contigs)

    output:
    tuple val(sample_id), path("${sample_id}_annotation"), emit: annotation
    
    script:
    """
    bakta \
    --db ${params.bakta_db} \
    --prefix ${sample_id} \
    --output ${sample_id}_annotation \
    ${contigs}
    """
}