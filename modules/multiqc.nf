process MULTIQC {

    publishDir "results/multiqc", mode: 'copy', overwrite: true

    input:
    path qc_files

    output:
    path "multiqc_report.html"
    
    script:
    """
    multiqc $qc_files
    """
}
