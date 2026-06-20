process MINIMAP2 {

    tag "$sample_id"

    publishDir "results/alignment", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(reads)
    path ref

    output:
    tuple val(sample_id), path("${sample_id}.sam")
    
    script:
    """
    minimap2 -a $ref $reads > ${sample_id}.sam
    """
     
}
