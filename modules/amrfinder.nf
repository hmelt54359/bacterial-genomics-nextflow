process AMRFINDER{
    publishDir "results/amrfinder", mode: 'copy'
    conda '/Users/hm/miniconda3/envs/amr-env'

    input:
    tuple val(sample_id), path(contigs)
    val organism

    output:
    tuple val(sample_id), path("${sample_id}_amr.tsv"), emit: amrfinder

    script:
    """
    amrfinder \
    -n ${contigs} \
    ${organism ? "-O ${organism}" : ""} \
    --name ${sample_id} \
    -o ${sample_id}_amr.tsv
    """
}


