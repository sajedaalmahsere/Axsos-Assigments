class Card{
    constructor(name,cost){
        this.name = name;
        this.cost = cost;
    }
}

class Unit extends Card{
    constructor(name,cost,power,health){
        super(name,cost);
        this.power = power;
        this.health = health;
    }

    attck(target){
        target.health -= this.power
    }

    heal(target){
        target.health +=  this.power
        this.power -= this.power
    }
}

class Effect extends Card{
    constructor(name, cost,text,stat,magnitude){
        super(name,cost);
        this.text = text;
        this.stat = stat;
        this.magnitude = magnitude;
    }

    play(target) {
    if(target instanceof Unit) {
        // implement card text here
        if(this.magnitude == "lower"){
            target.health -= this.stat
        }else{
            target.health += this.stat
        }
    } else {
        throw new Error( "Target must be a unit!" );
    }
}

}

const ninja = new Unit("Emil", 100, 90, 50)
const hardAlgo = new Effect("hard Algorithm", 10 , "Increase target's resilience by 3", 7, "high")
// console.log(ninja.health);

// hardAlgo.play(ninja);
// console.log(ninja.health);

const dojo = new Unit("saj", 40, 100, 60)
const algo = new Effect("Algo" , 30, "decrease target's resilience by 3", 3,"lower")
console.log(ninja.health);
console.log(dojo.power);
dojo.heal(ninja);
console.log(ninja.health);
console.log(dojo.power);
ninja.attck(dojo);


