import assert from "node:assert/strict";
import { suite, test } from "node:test";
import { network } from "hardhat";
import { getAddress, parseEther } from "viem";

suite("RealEstate", async function(){
    const { viem } = await network.connect();
    const [owner, from, to] = await viem.getWalletClients();
    
    test("Should verify to put money on balance of the owner and then withdraw it", async function(){
    const token = await viem.deployContract("RealEstate");
    const amount = parseEther("1")

    //put the money on balance
    const result = await token.write.deposit([amount]);
    //verify balance 
    await viem.assertions.emitWithArgs(
        result,
        token,
        "Deposit",
        [getAddress(owner.account.address), amount]
     );

    //withdraw money from balance 
    const toWithdraw = parseEther("1")
    await token.write.withdraw([toWithdraw]);

    //verify balance after withdraw action
    const balanceAfterWithdraw = await token.read.balanceOf([owner.account.address]);
    assert.equal(balanceAfterWithdraw, amount - toWithdraw);
   });


   test("Should transfer money for buying apartment", async function(){
     const token = await viem.deployContract("RealEstate");
     const amount = parseEther("10");

     //put the money on balance before selling operation
     await token.write.deposit([amount]);
     const balance = await token.read.balanceOf([owner.account.address]);
     assert.equal(balance, 10000000000000000000n)

    interface Apartment {
      id: bigint;
      location: string;
      price: bigint;
    }
    const apartment1: Apartment = { id: 1n, location: "Moscow", price: 1200n};
    const apartments: Apartment[] = [];
    apartments.push(apartment1);

    //adding apparment to the owners list
    await token.write.addApartmentToList([owner.account.address, 1n, "Moscow", 1200n]);
    //verify whether apartment has been added after 
    const exist = await token.read.apartmentExist([owner.account.address, 1n]);
    assert.equal(exist, true);

    //testing buyRealEstate function
    await token.write.buyRealEstate([apartment1, 5n, to.account.address])
    //testing whether apartment has been sold successfully and removed from owners list of apartments 
    const existAfterAction = await token.read.apartmentExist([owner.account.address, 1n]);
    assert.equal(existAfterAction, false);

    //testing owners balance after selling action
    const balanceAfterSellingAction = await token.read.balanceOf([owner.account.address]);
    assert.equal(balanceAfterSellingAction,  9999999999999999995n);
  });
});

