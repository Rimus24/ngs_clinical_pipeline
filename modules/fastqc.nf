process FASTQC {

    publishDir "results/fastqc", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(reads)

    output:
    tuple val(sample_id), path("*_fastqc.*")

    script:
    """
    fastqc $reads
    """
}
