//SPDX-License-Identifier:MIT
pragma solidity ^0.8.20;

/////To explain in my own words ,smart contract is a program written and stored on a blockchain.it runs just as written and detects errors if tthere is one,a smart contract controls money and logic without trusting no one.
contract Counter {

/////this stores number of counts , private means other  contracts cannot access or touch it.INTERESTINGLY,blockchain remembers this forever!.
uint256 private count;

/////stores who controls the contract publicly so everyone can see who owns it.
address public owner;

/////every constructor in smart contract is a special function that is executed or runs only once when the contract is deployed.
constructor(){

//this is the person calling the contract,deployer becomes the owner.Not magic,just "who press the button". 
owner = msg.sender;
    
}
function getCount() public view{
    return count;
    ////this function allows anyone to see the current count.
    ////view means it will not change anything on the blockchain,just read.
}
function increment() public {
require(msg.sender==owner , "Not owner");
    count += 1;
    /////require is a condition,if not met it stops execution and shows the message "Not owner".
    /////this function increases the count by 1.
}
 function decrement() public {
    require(msg.sender == owner , "Not owner");
    require(count > 0,"Cannot go below error");
    count -= 1;
    /////this function decreases the count by 1.    

}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           