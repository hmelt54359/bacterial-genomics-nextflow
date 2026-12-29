process AMRFINDER{
    
    publishDir "${params.outdir}/amrfinder", mode: 'copy'
    
    conda "${projectDir}/envs/amrfinder.yml"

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
    --database ${params.amrfinder_db} \
    --name ${sample_id} \
    -o ${sample_id}_amr.tsv
    """
}


