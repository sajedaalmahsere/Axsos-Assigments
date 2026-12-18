class Ninja{
    constructor(name, health ){
        this.name = name;
        this.health = health;
        this.speed = 3;
        this.strength = 3;
    }

    sayName(){
        console.log(`Your Ninja's name is ${this.name}`)
    }

    showStats(){
        console.log(`Your Ninja's name is ${this.name}, And your strength is ${this.strength}, And your speed is ${this.speed}, And your health is ${this.health}`)
    }

    drinkSake(){
        this.health += 10;
    }
}

const ninja1 = new Ninja("Sajeda", 50)
ninja1.sayName();
ninja1.showStats();
ninja1.drinkSake();
ninja1.showStats();

