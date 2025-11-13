export default function UserInput({ userInput, onChange}) {
  return <section id="user-input">
  	<div className="input-group">
  		<p>
  			<label>Initial investment</label>
  			<input 
  				type="number" 
  				required 
  				value={userInput.initialInvestment} 
  				onChange={(event) => onChange('initialInvestment', event.target.value)}/>
  		</p>
  		<p>
  			<label>Annual investment</label>
  			<input 
  				type="number"
  				value={userInput.annualInvestment} 
  				required 
  				onChange={(event) => onChange('annualInvestment', event.target.value)}/>
  		</p>
  	</div>

  	<div className="input-group">
  		<p>
  			<label>Expected investment</label>
  			<input 
  				type="number"
  				value={userInput.expectedReturn} 
  				required 
  				onChange={(event) => onChange('expectedReturn', event.target.value)}/>
  		</p>
  		<p>
  			<label>Duration</label>
  			<input 
	  			type="number"
	  			value={userInput.duration} 
	  			required 
	  			onChange={(event) => onChange('duration', event.target.value)}/>
  		</p>
  	</div>
  </section>
}