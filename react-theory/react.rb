=begin

-- Pure component
Components are use memoize to avoid re rendering the component when the props or state dont change.

-- State
State are the main factor in components. states are objects that contain data that could change in the lifecicly
of the component. So, whenever the state changes, the component re-render

State is similar to props but states are private meaning that if the parent component choose not to share the state
childrens componetns wont access it.



Stateful Components

- State means mutable data that component maintains which change over time due user actions, fetch api data.
- Manage their own state through user actions or api calls. they remenber the state such as user inputs.


Stateless components ( Functionals components)
Dont hold any state or data so the output is based on the props it receives.



-- State - Props
 -  State are managed by the component and are the one that trigger re-render on the parent and children component when its value change.
 - Props are passed by a parent component and are read only.


#dont re render
this.state.message = "hola"

#re renders
this.setState({ message: "Hello World" });


-- What is the purpose of callback function as an argument of setState()?

The callback function is invoked when setState finished and the component gets rendered. 
Since setState() is asynchronous the callback function is used for any post action.

Note: It is recommended to use lifecycle method rather than this callback function.

setState({ name: "John" }, () =>
  console.log("The name has updated and component re-rendered")
);


--- Syntethic events in react
Ensures that event works the same for all browsers usign reacct wrapper.


--- key in array 
Is used by react to identify if an item has been deleted, updated or created. Normally used id to maintain stability and performance.


-- Ref (Reference to an element but should be avoid )
 It could be usefull when referencing a text focus, text selection.


--- What is Virtual DOM ( Document object model )
Is an in memory representation of the dom That happens between rending and displaying the information ( reconciliation )


-- How does it work 
When ever something change in the UI it gets re-rendered in the virutal DOM which compares the elemnts in the DOM and only changes the modifies the ones that changed.

--Shadow DOM /Virtual DOM
Shadow down is a way of encapculation parts of the web from the rest of it.
So we attach a shadow dom to an element that contains javascript, css that those functionalities wont affect the rest.

=end