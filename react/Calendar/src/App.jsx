import { useState } from 'react'
import reactLogo from './assets/react.svg'
import viteLogo from './assets/vite.svg'
import heroImg from './assets/hero.png'
import './App.css'
import Day from './Day.jsx'
import { jsx } from 'react/jsx-runtime'

const MONTH = ['Janvier','Février', 'Mars', 'Avril', 'Mai', 'Juin', 'Juillet', 'Aout', 'Septembre', 'Octobre', 'Novembre', 'Decembre']

const DAY = ['Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche']

const DAY_LETTER = DAY.map(letter =>letter[0])

console.log(DAY_LETTER)

function App() {
  const ROW = []
  
  for(let j = 1 ; j< 32 ; j++ ){
    ROW.push(<Day jour={j} className={"backgroundOrange"}/>)
  }

  return (
    <>
      <article className='card'>
        <Day jour={MONTH[9]} className='mounth' />
        <section className='grid-7'>
          {DAY_LETTER.map((element,index)=>{
            return <Day jour={element} className={"backgroundOrange"} key={index}/>
          })}
        </section>
        <section className='grid-7 days'>
          {ROW.map((element, index)=>{
            return <Day jour={element} className={"backgroundOrange"} key={index}/>
          })}
        </section>
      </article>
    </>
  )
}

export default App
