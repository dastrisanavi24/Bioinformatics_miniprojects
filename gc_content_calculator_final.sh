mkdir gc_content_calculator_final
touch sample.fasta
cat << 'EOF' > sample.fasta
>seq1_test
ATGCGCATATGC
EOF
echo "Running GC content analysis and calculating their percentage in a sequence"
total_gc=$(grep -v ">" sample.fasta | tr -d '\n' | grep -o "[GC]" | wc -l)
total_len=$(grep -v ">" sample.fasta | tr -d '\n' | wc -c)
echo "Total GC Bases are: $total_gc"
echo "Total Bases are: $total_len"
percentage=$(awk "BEGIN {print ($total_gc / $total_len) * 100}")
echo "Total GC Content in percentage is: ${percentage}%"
echo "running is complete with the result of the analysis."
