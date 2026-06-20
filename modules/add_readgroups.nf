process ADD_READGROUPS {

    tag "$sample_id"

    container 'broadinstitute/picard:2.27.5'

    publishDir "results/alignment", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(bam)

    output:
    tuple val(sample_id), path("${sample_id}.rg.bam")

    script:
    """
    picard AddOrReplaceReadGroups \
        I=$bam \
        O=${sample_id}.rg.bam \
        RGID=$sample_id \
        RGLB=lib1 \
        RGPL=ILLUMINA \
        RGPU=unit1 \
        RGSM=$sample_id \
        VALIDATION_STRINGENCY=SILENT
    """
}
