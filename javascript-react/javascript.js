// import * from asd.  ( import as variable as an object )
// export default ( export the only variable in that file.)

//Reference 

//. Means with arrays and objects we store the address in memory so when we edit them we go for where the obejct is stored and modify them without creating a new one. 

//Primitivve
// String, numbers and booleans means that all values all inmutables and when we edit them we create a new record of the obeject



//props Children
// <Header> props is what is inside here  </Header>



// when updating a state from true to false, for example: const isEdition, setEditing = useState(false)
// setEditing(!isEditing) is not recommended by react
// setEditing( isEditing => !isEditing) is better to pass it as a function since this the state is made async and we are always
// 																			guaranting that the latest version of editing is used when editing the state.



//UPDATE OBJECTS in state using spread operator
// const updatedUser = { ...user }
// updatedUser.name = 'kevin'
// WHY = Because if the the data is an object or an array we are dealing with the reference of the object 


// IN CASE I NEED TO PASS ARGUMENTS TO HANDLE EVER FUNCITON
// <button onClick={ () => handleSelect(row, rowIndex)}>


//TO CONVERT STRING TO NUMBER let var = +number


//STYLED COMPONENTS
// WHEN USing & you are saying that all the obejcts after that component will be applied any css style.
// that component and the image apply x.
// ex: & img {
// 	with: 5rem
// }



//REducer
// reduces complexity to a simpler one.