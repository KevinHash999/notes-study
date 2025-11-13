function isSubsequence(arr1, arr2) {
  // good luck. Add any arguments you deem necessary.

  let fp = 0
  let sp = 0 
    
 	while(sp < arr2.length){
 
	 if (arr1[fp] === arr2[sp]) {
	 	fp += 1
	 }

	 if(fp === arr1.length){
	 	return true
	 }

	 sp += 1
	}
	return false
}
/*

fp = 0
sp = 0

if find +fp y +sp

if not found +sp

if(fp === arr1.length ){
	return true
}

if 
hello 

hello word
*/
console.log(isSubsequence('hello', 'hello world')); // true
console.log(isSubsequence('sing', 'sting')); // true
console.log(isSubsequence('abc', 'abracadabra')); // true
console.log(isSubsequence('abc', 'acb')); // false (order matters)