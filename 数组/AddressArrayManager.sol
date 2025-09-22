// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AddressArrayManager {
    // 存储地址数组
    address[] private addressArray;
    
    // 添加地址到数组
    function addAddress(address _addr) public {
        addressArray.push(_addr);
    }
    
    // 获取当前数组
    function getAddressArray() public view returns (address[] memory) {
        return addressArray;
    }
    
    // 计算地址数值总和
    // 注意：这里将地址转换为uint256来计算总和
    function sumAddresses(address[] memory _addresses) public pure returns (uint256) {
        uint256 sum = 0;
        for (uint i = 0; i < _addresses.length; i++) {
            sum += uint256(uint160(_addresses[i]));
        }
        return sum;
    }
    
    // 获取当前存储的地址数组总和
    function getCurrentSum() public view returns (uint256) {
        return sumAddresses(addressArray);
    }
    
    // 删除特定索引的元素并调整数组长度
    function removeAddressByIndex(uint256 _index) public {
        require(_index < addressArray.length, "Index out of bounds");
        
        // 将最后一个元素复制到要删除的位置，然后删除最后一个元素
        if (_index < addressArray.length - 1) {
            addressArray[_index] = addressArray[addressArray.length - 1];
        }
        addressArray.pop();
    }
    
    // 删除特定地址（删除第一次出现的）
    function removeAddress(address _addr) public returns (bool) {
        for (uint i = 0; i < addressArray.length; i++) {
            if (addressArray[i] == _addr) {
                removeAddressByIndex(i);
                return true;
            }
        }
        return false;
    }
    
    // 获取数组长度
    function getArrayLength() public view returns (uint256) {
        return addressArray.length;
    }
}