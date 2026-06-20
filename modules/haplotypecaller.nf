process HAPLOTYPECALLER {

    tag "$sample_id"

    publishDir "results/vcf", mode: 'copy', overwrite: true
    input:
    tuple val(sample_id), path(bam), path(bai)
    path ref

    output:
    tuple val(sample_id), path("${sample_id}.vcf.gz")

    script:
    """
    gatk HaplotypeCaller \
        -R /reference/GRCh38.fa \
        -I $bam \
        -O ${sample_id}.vcf.gz
    """


}
