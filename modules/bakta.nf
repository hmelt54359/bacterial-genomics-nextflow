process BAKTA{
    publishDir "results/bakta", mode: 'copy'
    conda '/Users/hm/miniconda3/envs/bakta-env'

    input:
    tuple val(sample_id), path(contigs)

    output:
    tuple val(sample_id), path("${sample_id}_annotation"), emit: annotation
    
    script:
    """
    bakta \
    --db /Users/hm/databases/bakta/db-light \
    --prefix ${sample_id} \
    --output ${sample_id}_annotation \
    ${contigs}
    """
}