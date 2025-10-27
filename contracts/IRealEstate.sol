// SPDX-License-Identifier: UNLICENSED

pragma solidity 0.8.30;

interface IRealEstate {

    struct Apartment {
        uint id;
        string location;
        uint price;

    }

    event Deposit(address account, uint amount);

    event Approval(address indexed owner, address indexed spender, uint256 amount);

    event Transfer(address indexed from, address indexed to, uint256 amount);


   /*
    * Testing owner's balances
    */
    function balanceOf(address account) external view returns (uint); 

   /* 
    * deposit function puts money amount
    * on balance of certain owners
    */
    function deposit(uint amount) external payable; 
   
   /* 
    * With withdraw function money amount 
    * can be taken from owners balances
    */
    function withdraw(uint amount) external;

   /* 
    * With buyRealEstate function one can
    * buy from owners apartment's list any apartment,
    */
    function buyRealEstate(Apartment calldata apartment, uint moneyAmount, address buyer) external returns (bool);

    
   /* 
    * Testing availability of apartment 
    * in owners's listOfApartments by id
    * and it prevents from adding duplicate apartments
    */
    function addApartmentToList(address owner, uint id, string memory _location, uint _price) external;
    
}