nextflow.enable.dsl=2

include { FASTQC }    from './modules/fastqc.nf'
include { MULTIQC }   from './modules/multiqc.nf'
include { MINIMAP2 }  from './modules/minimap2.nf'
include { SAM_TO_BAM } from './modules/sam_to_bam.nf'
include { ADD_READGROUPS } from './modules/add_readgroups.nf'
include { SORT_BAM }  from './modules/sort_bam.nf'
include { INDEX_BAM } from './modules/index_bam.nf'
include { HAPLOTYPECALLER }   from './modules/haplotypecaller.nf'
include { VEP } from './modules/vep.nf'
include { PARSE_VEP } from './modules/parse_vep.nf'
include { ACMG } from './modules/acmg.nf'
include { CLINICAL_REPORT } from './modules/clinical_report.nf'

workflow {

    /*
     * -------------------------
     * INPUT CHANNELS
     * -------------------------
     */
    reads_ch = Channel.fromPath(params.reads)
        .map { f -> tuple(f.baseName, f) }

    ref_ch = Channel.value(file(params.ref))


    /*
     * -------------------------
     * QC
     * -------------------------
     */
    FASTQC(reads_ch)

    qc_files = FASTQC.out.map { it[1] }
    MULTIQC(qc_files)


    /*
     * -------------------------
     * ALIGNMENT
     * -------------------------
     */
    MINIMAP2(reads_ch, ref_ch)

    sam_ch = MINIMAP2.out
    bam_ch = SAM_TO_BAM(sam_ch)
    rg_ch = ADD_READGROUPS(bam_ch)
    sorted_ch = SORT_BAM(rg_ch)
    indexed_ch = INDEX_BAM(sorted_ch)


    /*
     * -------------------------
     * VARIANT CALLING
     * -------------------------
     */
    vcf_ch = HAPLOTYPECALLER(indexed_ch, ref_ch)

    /*
     * -------------------------
     * VEP ANNOTATION
     * -------------------------
     */
    clinvar_vcf = file("resources/clinvar/clinvar.vcf.gz")
    clinvar_tbi = file("resources/clinvar/clinvar.vcf.gz.tbi")

    vep_ch = VEP(vcf_ch, clinvar_vcf, clinvar_tbi)

    /*
     * -------------------------
     * CLINICAL INTERPRETATION
     * -------------------------
     */
    parsed = PARSE_VEP(vep_ch)
    acmg_ch = ACMG(parsed)

    CLINICAL_REPORT(acmg_ch)

}

