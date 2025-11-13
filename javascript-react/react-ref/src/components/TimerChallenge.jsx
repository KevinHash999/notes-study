import { useState, useRef } from 'react';


export default function TimerChallenge({ title, targetTime}) {
	const [timerStarted, setTimerStarted] = useState(false)
	const [timerExperired, setTimerExperired] = useState(false)
	const timer = useRef();

	function handleStart(){
		timer.current = setTimeout(() =>{
			setTimerExperired(true)
		},
			targetTime * 1000
		)
		setTimerStarted(true)
	}

	function handleStop(){
		clearTimeout(timer.current);
	}

	return <section className="challenge">
		<h2> {title} </h2>
		{timerExperired && <p>You lost</p>}
		<p className="challenge-time">
			{targetTime} second {targetTime > 1 ? 's' : ''}
		</p>
		<p>
			<button onClick={timerStarted ? handleStop : handleStart }>
				{timerStarted ? 'Stop' : 'Start'}
			</button>
		</p>
		<p className={timerStarted ? 'active' : ''}>
			{ timerStarted ? 'Time is running' : 'Timer innactive'}
		</p>
	</section>
}