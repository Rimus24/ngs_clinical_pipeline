process PARSE_VEP {

    input:
    tuple val(sample_id), path(vep_vcf)

    output:
    tuple val(sample_id), path("${sample_id}.parsed.json")

    script:
    """
    python3 << EOF
import json

sample = "${sample_id}"
input_file = "${vep_vcf}"

variants = []

with open(input_file) as f:

    csq_fields = []

    for line in f:

        if line.startswith("##INFO=<ID=CSQ"):

            desc = line.split("Format: ")[1]
            desc = desc.split('">')[0]

            csq_fields = desc.split("|")

        if line.startswith("#"):
            continue

        cols = line.strip().split("\t")

        chrom = cols[0]
        pos = cols[1]
        ref = cols[3]
        alt = cols[4]
        info = cols[7]

        if "CSQ=" not in info:
            continue

        csq_string = info.split("CSQ=")[1].split(";")[0]

        canonical = None

        for ann in csq_string.split(","):

            values = ann.split("|")

            rec = dict(zip(csq_fields, values))

            if rec.get("CANONICAL") == "YES":
                canonical = rec
                break

        if canonical is None:
            continue

        variants.append({

            "chrom": chrom,
            "pos": pos,
            "ref": ref,
            "alt": alt,

            "gene":
                canonical.get("SYMBOL",""),

            "transcript":
                canonical.get("Feature",""),

            "consequence":
                canonical.get("Consequence",""),

            "impact":
                canonical.get("IMPACT",""),

            "canonical":
                canonical.get("CANONICAL",""),

            "clinvar_significance":
                canonical.get("ClinVar_CLNSIG",""),

            "clinvar_disease":
                canonical.get("ClinVar_CLNDN","")
        })

output = {
    "sample": sample,
    "variants": variants
}

with open("${sample_id}.parsed.json","w") as out:
    json.dump(output,out,indent=2)
EOF
    """
}