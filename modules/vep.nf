process VEP {

    container 'ensemblorg/ensembl-vep'

    input:
    tuple val(sample_id), path(vcf)
    path clinvar_vcf
    path clinvar_tbi

    output:
    tuple val(sample_id), path("${sample_id}.vep.vcf")

    script:
    """
    vep \
      --input_file ${vcf} \
      --output_file ${sample_id}.vep.vcf \
      --vcf \
      --cache_version 115 \
      --offline \
      --dir_cache /opt/vep/.vep \
      --species homo_sapiens \
      --assembly GRCh38 \
      --everything \
      --symbol \
      --canonical \
      --check_existing \
      --custom ${clinvar_vcf},ClinVar,vcf,exact,0,CLNSIG,CLNDN \
      --no_stats \
      --force_overwrite
    """
}