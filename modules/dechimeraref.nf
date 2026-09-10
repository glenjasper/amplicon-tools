process DECHIMERA_REF {
  tag { fasta.getName() }
  cpus { params.threads }
  time '2h'

  conda "${projectDir}/envs/vsearch.yml"

  publishDir "${params.output_path}/dechimered_ref", mode: 'copy', overwrite: true

  input:
    path fasta
    path fasta_db

  output:
    tuple path('ref.nonchimeras.fa'), path('status.txt')

  script:
  """
  set -euo pipefail

  vsearch --uchime_ref ${fasta} \
          --db ${fasta_db} \
          --sizein \
          --sizeout \
          --fasta_width 0 \
          --nonchimeras ref.nonchimeras.fa \
          --threads ${task.cpus}

  if [[ ! -s ref.nonchimeras.fa ]]; then
    echo "EMPTY" > status.txt
  else
    echo "OK" > status.txt
  fi
  """
}
