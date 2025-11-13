// Multiple Pointers - averagePair
// Write a function called averagePair. 
// Given a sorted array of integers and a target average, determine if there is a pair of values 
// in the array where the average of the pair equals the target average. 
// There may be more than one pair that matches the average target.

function averagePair(arr, num){
  // add whatever parameters you deem necessary - good luck!
  if(arr.length < 1){
    return false
  }

  let l = 0
  let r = arr.length - 1

  while(l < r){
    const avr = (arr[r] + arr[l]) / 2
    // console.log(avr)
    // console.log(arr[r])
    if(avr === num){
      return true
    }

    if(avr < num){
      l += 1
    }else{
      r -= 1
    }
  }

  return false
}

console.log(averagePair([1,2,3],2.5)) // true
console.log(averagePair([1,3,3,5,6,7,10,12,19],8)) // true
console.log(averagePair([-1,0,3,4,5,6], 4.1)) // false
console.log(averagePair([],4)) // false