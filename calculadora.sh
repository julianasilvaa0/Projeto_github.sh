#!/bin/bash

echo "=== Calculadora Simples ==="
read -p "Digite o primeiro número: " num1
read -p "Digite o segundo número: " num2

echo "Escolha a operação:"
echo "1 - Soma (+)"
echo "2 - Subtração (-)"
echo "3 - Multiplicação (*)"
echo "4 - Divisão (/)"
read -p "Opção: " op

case $op in
    1) res=$(echo "$num1 + $num2" | bc) ;;
    2) res=$(echo "$num1 - $num2" | bc) ;;
    3) res=$(echo "$num1 * $num2" | bc) ;;
    4) 
       if [ "$num2" -eq 0 ]; then
           echo "Erro: Divisão por zero!"
           exit 1
       fi
       res=$(echo "scale=2; $num1 / $num2" | bc) 
       ;;
    *) echo "Opção inválida!"; exit 1 ;;
esac

echo "Resultado: $res"
