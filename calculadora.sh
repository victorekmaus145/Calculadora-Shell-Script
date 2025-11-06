#!/bin/bash

# Função da calculadora
calculadora() {
    while true; do
        read -p "Digite o primeiro número (ou 's' para sair): " entrada_num1
        
        # Verifica se o usuário quer sair
        if [ "$entrada_num1" = "s" ] || [ "$entrada_num1" = "S" ]; then
            echo "Obrigado por usar a calculadora!"
            break
        fi
        
        read -p "Digite o segundo número: " num2
        read -p "Digite a operação (+, -, *, /): " operacao
        
        # Verifica se as entradas são números válidos
        if ! [[ "$entrada_num1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$num2" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
            echo "Erro: Entrada inválida. Por favor, digite números válidos."
            continue
        fi
        
        # Realiza a operação matemática
        case $operacao in
            "+")
                resultado=$(echo "$entrada_num1 + $num2" | bc -l)
                ;;
            "-")
                resultado=$(echo "$entrada_num1 - $num2" | bc -l)
                ;;
            "*")
                resultado=$(echo "$entrada_num1 * $num2" | bc -l)
                ;;
            "/")
                if [ "$num2" = "0" ] || [ "$num2" = "0.0" ]; then
                    echo "Erro: Divisão por zero."
                    continue
                else
                    resultado=$(echo "scale=2; $entrada_num1 / $num2" | bc -l)
                fi
                ;;
            *)
                echo "Operação inválida."
                continue
                ;;
        esac
        
        echo -e "\nO resultado de $entrada_num1 $operacao $num2 é: $resultado\n"
    done
}

# Mensagem inicial
echo "Calculadora em Shell Script"
echo "==========================="

# Chama a função calculadora
calculadora
