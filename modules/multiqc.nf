process MULTIQC {

    publishDir "${params.outdir}/multiqc", mode: 'copy'

    conda "${projectDir}/envs/multiqc.yml"

    input:
    path reports

    output:
    path "multiqc_report.html", emit: html

    script:
    """
    multiqc .
    """
}
