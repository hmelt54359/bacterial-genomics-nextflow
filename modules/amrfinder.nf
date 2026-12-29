process AMRFINDER{
    publishDir "results/amrfinder", mode: 'copy'
    conda '/Users/hm/miniconda3/envs/amr-env'

    input:
    tuple val(sample_id), path(contigs)
    
    output:
    tuple val(sample_id), path("${sample_id}_amr.tsv"), emit: amrfinder

    script:
    def organism_arg = params.organism ? "-O ${params.organism}" : ""
    """
    amrfinder \
    -n ${contigs} \
    ${organism_arg} \
    --name ${sample_id} \
    -o ${sample_id}_amr.tsv
    """
}


