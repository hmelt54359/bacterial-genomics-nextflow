process QUAST {

    publishDir "${params.outdir}/quast", mode: 'copy'

    conda "${params.quast_env ?: projectDir + '/envs/quast.yml'}"

    input:
    tuple val(sample_id), path(contigs)

    output:
    tuple val(sample_id), path("${sample_id}_quast"), emit: report

    script:
    """
    quast.py \\
        ${contigs} \\
        -o ${sample_id}_quast
    """
}