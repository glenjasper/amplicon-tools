process JOIN {
  tag { "unify all" }
  cpus 1
  time '2h'

  conda "${projectDir}/envs/python.yml" 

  publishDir "${params.output_path}/joined", mode: 'copy', overwrite: true

  input:
    path manifest

  output:
    tuple path('joined.fq'), path('joined.stats.txt')

  script:
  """
  set -euo pipefail

  date >> joined.stats.txt

  > joined.fq
  cat ${manifest} | xargs -I '{}' cat '{}' >> joined.fq

  echo "Number_of_sequences=\$((\$(wc -l < joined.fq) / 4))" >> joined.stats.txt
  date >> joined.stats.txt
  """
}
