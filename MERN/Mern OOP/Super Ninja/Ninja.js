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


class Sensei extends Ninja{
    constructor(name){
        super(name)
        this.wisdom = 10;
        this.health = 200;
        this.speed = 10;
        this.strength = 10;
    }

    speakWisdom(){
        super.drinkSake();
        console.log("What one programmer can do in one month, two programmers can do in two months.")
    }
}

const superSensei = new Sensei("Sajeda");
superSensei.speakWisdom();
superSensei.showStats();
