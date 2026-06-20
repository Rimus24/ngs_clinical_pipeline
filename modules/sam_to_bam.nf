process SAM_TO_BAM {

    publishDir "results/alignment", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(sam)

    output:
    tuple val(sample_id), path("${sample_id}.bam")

    script:
    """
    samtools view -Sb $sam > ${sample_id}.bam
    """
}
