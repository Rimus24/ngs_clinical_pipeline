process SORT_BAM {

    publishDir "results/alignment", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(bam)

    output:
    tuple val(sample_id), path("${sample_id}.sorted.bam")

    script:
    """
    samtools sort -o ${sample_id}.sorted.bam $bam
    """
}