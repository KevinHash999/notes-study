// sorted array
// [-3,-2,-1,0, 1,2,3]

//return the first pair where the sum is 0 or undefeined if a pair does not exist
function sumZero(arr){
	let l = 0
	let r = arr.length - 1

	while(l < r){
		let sum = arr[l] + arr[r]

		if(sum === 0){
			return [arr[l], arr[r]];
		}
		if(sum > 0){
			r -= 1
		}
		if(sum < 0){
			l += 1
		}
	}

	return undefined;

}


console.log(sumZero([-3, -2, -1, 0, 1, 2, 3])) // [-3, 3]
console.log(sumZero([-2, 0, 1, 3])) // undefined
console.log(sumZero([1, 2, 3])) // undefined

console.log(sumZero([-4,-3,-2,-1,0,5,10]))