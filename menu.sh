#!/bin/bash

check_prime() {
    n=$1
    if [ $n -le 1 ]; then
        echo "$n is NOT a prime number"
        return
    fi

    for ((i=2; i<=n/2; i++)); do
        if [ $((n % i)) -eq 0 ]; then
            echo "$n is NOT a prime number"
            return
        fi
    done
    echo "$n is PRIME number"
}

check_leap() {
    y=$1
    if [ $((y % 400)) -eq 0 ] || [ $((y % 4)) -eq 0 ] && [ $((y % 100)) -ne 0 ]; then
        echo "$y is a LEAP year"
    else
        echo "$y is NOT a leap year"
    fi
}

sum_series() {
    n=$1
    sum=0
    for ((i=1; i<=n; i++)); do
        sum=$((sum + i))
    done
    echo "sum from 1 to $n = $sum"
}

echo "Enter a number:"
read num

while true; do
    echo "1. Check Prime"
    echo "2. Check Leap Year"
    echo "3. Sum of Series"
    echo "4. Exit"
    read choice

    case $choice in
        1) check_prime $num ;;
        2) check_leap $num ;;
        3) sum_series $num ;;
        4) echo "Exiting..."; exit ;;
        *) echo "Invalid choice" ;;
    esac
done
