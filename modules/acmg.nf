process ACMG {

    tag "$sample_id"
    publishDir "results/acmg", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(vep_json)

    output:
    tuple val(sample_id), path("${sample_id}.acmg.json"), emit: acmg_json

    script:
    """
python3 << EOF
import json

sample = "${sample_id}"

with open("${vep_json}") as f:
    data = json.load(f)

variants = data.get("variants", [])

def classify(v):

    csq = v.get("consequence","").lower()
    clinvar = v.get("clinvar_significance","").lower()

    if "pathogenic" in clinvar:
        return "Pathogenic"

    if "likely pathogenic" in clinvar:
        return "Likely pathogenic"

    if "stop_gained" in csq or "frameshift" in csq:
        return "Pathogenic-like (PVS1)"

    if "missense" in csq:
        return "VUS / Likely pathogenic (PM1-like)"

    if "synonymous" in csq:
        return "Likely benign"

    return "VUS"


results = []

for v in variants:

    results.append({

        "variant": v,

        "clinical_interpretation": {
            "acmg_class": classify(v),
            "evidence_level": "clinvar" if v.get("clinvar_significance") else "inferred"
        }
    })

output = {
    "sample": sample,
    "acmg_results": results
}

out_file = "${sample_id}.acmg.json"

with open(out_file, "w") as o:
    json.dump(output, o, indent=2)

print("WROTE:", out_file)
EOF
    """
}