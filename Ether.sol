//Ether

//Sending and receiving ETH safely.

pragma solidity ^0.8.19;
contract EtherExample {
    receive() external payable {}
    function sendTo(address payable to) public payable {
        require(msg.value > 0, "send ETH");
        (bool ok,) = to.call{value: msg.value}("");
        require(ok, "transfer failed");
    }
    function getBalance() public view returns (uint) { return address(this).balance; }
}