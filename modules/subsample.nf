process SUBSAMPLE {
  tag { fastq.getName() }
  cpus { params.threads }
  time '2h'

  conda "${projectDir}/envs/vsearch.yml"

  publishDir "${params.output_path}/subsample", mode: 'copy', overwrite: true

  input:
    path fastq
    val subset_size

  output:
    path 'subset.fq'

  script:
  """
  set -euo pipefail

  vsearch --fastx_subsample ${fastq} \
          --sample_size ${subset_size} \
          --fastqout subset.fq \
          --threads ${task.cpus}
  """
}
