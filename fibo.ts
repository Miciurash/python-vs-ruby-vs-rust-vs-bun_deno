const fibo = (n: number): number => {
    if (n <= 1) {
        return n;
    }
    else {
        return fibo(n - 1) + fibo(n - 2);
    }
}

const label = process.argv[2];
const n = parseInt(process.argv[3]);
let sum = 0;
for (let i = 0; i < 3; i++) {
    const start = performance.now();
    fibo(n);
    const end = performance.now();
    sum += (end - start) / 1000;  // convert milliseconds to seconds
}
console.log((sum / 3).toFixed(9), label);
