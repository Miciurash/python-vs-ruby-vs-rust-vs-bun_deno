const bubble = (arr: number[]): number[] => {
    const n = arr.length;
    for (let i = 0; i < n; i++) {
        for (let j = 0; j < n - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                [arr[j], arr[j + 1]] = [arr[j + 1], arr[j]];
            }
        }
    }
    return arr;
}

const getRandomInt = (max: number): number => {
    return Math.floor(Math.random() * max);
}

const label = process.argv[2];
const n = parseInt(process.argv[3]);
let sum = 0;
for (let i = 0; i < 3; i++) {
    const arr = Array.from({ length: n }, _ => getRandomInt(n));
    const start = performance.now();
    bubble(arr);
    const end = performance.now();
    sum += (end - start) / 1000;  // convert milliseconds to seconds
}
console.log((sum / 3).toFixed(9), label);
