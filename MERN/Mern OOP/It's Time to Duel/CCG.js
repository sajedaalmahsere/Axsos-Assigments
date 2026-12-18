
class Unit {
    constructor(name,cost,power,resilience){
        this.name = name;
        this.cost = cost;
        this.power = power;
        this.resilience = resilience;
    }

    attack(target){
        target.resilience -= this.power
    }
}

class Effect{
    constructor(name, cost,text,stat,magnitude){
        this.name = name;
        this.cost = cost;
        this.text = text;
        this.stat = stat;
        this.magnitude = magnitude;
    }

    play(target) {
    if(target instanceof Unit) {
        // implement card text here
        target[this.stat] += this.magnitude;
    } else {
        throw new Error( "Target must be a unit!" );
    }
}

}

const redBeltNinja = new Unit("Red Belt Ninja", 3, 3, 4);
const blackBeltNinja = new Unit("Black Belt Ninja", 4, 5, 4);

const hardalgorithm = new Effect("Hard Algorithm",2,"increase target's resilience by 3", "resilience",+3)
const unhandledpromiserejection = new Effect("Unhandled Promise Rejection", 1, "reduce target's resilience by 2","resilience", -2)
const pairprogramming = new Effect("Pair Programming", 3, "	increase target's power by 2", "power", +2)

hardalgorithm.play(redBeltNinja);

unhandledpromiserejection.play(redBeltNinja);

pairprogramming.play(redBeltNinja);

redBeltNinja.attack(blackBeltNinja);