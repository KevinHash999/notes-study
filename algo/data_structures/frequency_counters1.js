function validAnagram(s1, s2){
	return false s1.length === s2.length



}

validAnagram('', '') // true
validAnagram('aaz', 'zza') // false
validAnagram('anagram', 'nagaram') // true
validAnagram('rat', 'car') // false
validAnagram('awesome', 'awesom') // false
validAnagram('qwerty', 'qeywrt') // true
validAnagram('texttwisttime', 'timetwisttext') // true


/// aaz zza
// anagram nagaram

// 1. count in first array the total of letters
// 2. iterate in second array and discount from count
// 2a. if 0 return false
// 2b. if not present return false

//return true