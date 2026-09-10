process PRECLUSTER {
  tag { fasta.getName() }
  cpus { params.threads }
  time '2h'

  conda "${projectDir}/envs/vsearch.yml"

  publishDir "${params.output_path}/preclustered", mode: 'copy', overwrite: true

  input:
    path fasta
    val cluster_identity

  output:
    tuple path('preclustered.fa'), path('preclustered.uc'), path('status.txt')

  script:
  """
  set -euo pipefail

  vsearch --cluster_size ${fasta} \
          --id ${cluster_identity} \
          --strand plus \
          --sizein \
          --sizeout \
          --fasta_width 0 \
          --uc preclustered.uc \
          --centroids preclustered.fa \
          --threads ${task.cpus}

  if [[ ! -s preclustered.fa ]]; then
    echo "EMPTY" > status.txt
  else
    echo "OK" > status.txt
  fi
  """
}
