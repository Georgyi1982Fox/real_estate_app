// SPDX-License-Identifier: UNLICENSED

pragma solidity 0.8.30;

import "./IRealEstate.sol";

contract RealEstate is IRealEstate {
  mapping(address => uint) public override balanceOf;

  mapping(address => Apartment[]) public listOfApartments;

  mapping(address => mapping(uint => bool)) public apartmentExist;


 /* 
  * deposit function puts money amount
  * on balance of certain owners
  */
  function deposit(uint amount) external override payable {
    balanceOf[msg.sender] += amount;

    emit Deposit(msg.sender, amount);
  }

  /* 
  * With withdraw function money amount 
  * can be taken from owners balances
  */
  function withdraw(uint amount) external override {
    require(balanceOf[msg.sender] >= amount, "Amount for withdrawing is invalid");
    balanceOf[msg.sender] -= amount;
  }

  /* 
  * With buyRealEstate function one can
  * buy from owners apartment's list any apartment,
  * which is stored in owner's listOfApartments storage of smart contract.
  * After this operation the buyer's balance is reduced by 
  * money amount he payed for apartment and the sellers balances 
  * is increased accordingly and the sold apartment is removed from 
  * apartment owners listOfApartments storage 
  */
  function buyRealEstate(Apartment calldata apartment, uint amount, address seller) external override returns (bool) {
    uint balance = balanceOf[msg.sender];
    require(balance > amount, "Insufficient balance");
    uint256 length = listOfApartments[msg.sender].length;
    Apartment[] memory apartments = listOfApartments[msg.sender];
    for (uint i =0; i < length; i++) {
        if (apartments[i].id == apartment.id) {
       
        balanceOf[msg.sender] -= amount;
        balanceOf[seller] += amount;
        listOfApartments[msg.sender][i] = apartments[length - 1];
        listOfApartments[msg.sender].pop();
        apartmentExist[msg.sender][apartments[i].id ] = false;

        break;
      }
    }
     emit Transfer(msg.sender, seller, amount);

     return true;
  }

  /* 
  * Testing availability of apartment 
  * in owners's listOfApartments by id
  * and it prevents from adding duplicates
  */
  function addApartmentToList(address owner, uint id, string memory _location, uint _price) external override {
    bool exist = apartmentExist[owner][id];
    require(!exist, "Apartment with this id already exists");
    listOfApartments[owner].push(Apartment(id,_location, _price));
    apartmentExist[owner][id] = true;
  } 

  function getApartmentByUser(address owner) internal view returns (Apartment[] memory aparmnents) {
    return listOfApartments[owner];
  }  
}