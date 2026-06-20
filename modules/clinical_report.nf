process CLINICAL_REPORT {

    tag "$sample_id"
    publishDir "results/report", mode: 'copy', overwrite: true

    input:
    tuple val(sample_id), path(acmg_json)

    output:
    path "${sample_id}.clinical_report.json"
    path "${sample_id}.clinical_report.html"

    script:
    """
python3 << EOF
import json

sample = "${sample_id}"

# ======================
# LOAD INPUT
# ======================
with open("${acmg_json}") as f:
    data = json.load(f)

variants = data.get("acmg_results", [])

summary = {
    "total": len(variants),
    "pathogenic_like": 0,
    "likely_pathogenic_like": 0,
    "vus": 0
}

rows = []

# ======================
# PROCESS VARIANTS
# ======================
for v in variants:

    var = v.get("variant", {})
    clin = v.get("clinical_interpretation", {})

    acmg = clin.get("acmg_class", "VUS")

    if "PVS1" in acmg:
        summary["pathogenic_like"] += 1
    elif "PM" in acmg:
        summary["likely_pathogenic_like"] += 1
    elif acmg == "VUS":
        summary["vus"] += 1

    rows.append(
        f"<tr>"
        f"<td>{var.get('chrom','')}</td>"
        f"<td>{var.get('pos','')}</td>"
        f"<td>{var.get('gene','')}</td>"
        f"<td>{var.get('consequence','')}</td>"
        f"<td>{acmg}</td>"
        f"</tr>"
    )

rows_html = "\\n".join(rows)

# ======================
# WRITE JSON OUTPUT
# ======================
with open(f"{sample}.clinical_report.json", "w") as f:
    json.dump({
        "sample": sample,
        "summary": summary,
        "variants": variants
    }, f, indent=2)

# ======================
# BUILD HTML REPORT
# ======================
html = f\"\"\"<html>
<head>
<title>Clinical Report {sample}</title>
<style>
body {{ font-family: Arial; margin: 20px; }}
table {{ border-collapse: collapse; width: 100%; }}
th, td {{ border: 1px solid #ddd; padding: 6px; font-size: 12px; }}
th {{ background: #2c3e50; color: white; }}
</style>
</head>

<body>

<h1>Clinical Report - {sample}</h1>

<p><b>Total variants:</b> {summary['total']}</p>
<p><b>Pathogenic-like:</b> {summary['pathogenic_like']}</p>
<p><b>Likely pathogenic-like:</b> {summary['likely_pathogenic_like']}</p>
<p><b>VUS:</b> {summary['vus']}</p>

<table>
<tr>
<th>Chrom</th><th>Pos</th><th>Gene</th><th>Consequence</th><th>ACMG</th>
</tr>

{rows_html}

</table>

</body>
</html>
\"\"\"

with open(f"{sample}.clinical_report.html", "w") as f:
    f.write(html)

print("DONE:", sample)

EOF
    """
}