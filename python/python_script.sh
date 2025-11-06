#!/bin/bash

# Este é um script para gerar um relatório diário
# Data Atual

data_atual=$(date +"%Y-%m-%d")
# Diretório de saída para relatórios 
output_dir="/home/victor-emanuel-gomes-da-silva/modulo1/python/usuario/relatorios"

# Criar o diretório se não existir
mkdir -p "$output_dir"

# Gera o relatório com os dados de análise
python3 script_analise.py > "$output_dir/relatorio_$data_atual.txt"

echo "Relatório diário gerado em:"
echo "$output_dir/relatorio_$data_atual.txt"
