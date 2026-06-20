process ALIGNMENT {

    tag "$sample_id"

    publishDir "results/alignment", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(reads)
    path ref

    output:
    tuple val(sample_id), path("${sample_id}.bam")

    script:
    """
    bwa mem $ref $reads \
        | samtools view -bS - \
        > ${sample_id}.bam
    """
}