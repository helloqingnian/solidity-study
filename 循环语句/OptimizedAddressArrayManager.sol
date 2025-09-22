// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// 优化上面的数组合约
contract OptimizedAddressArrayManager {
    // 存储地址数组
    address[] private addressArray;
    
    // 使用映射来快速查找地址在数组中的索引位置
    // 索引值从1开始，0表示不存在（因为Solidity中映射的默认值是0）
    mapping(address => uint256) private addressToIndex;
    
    // 事件声明
    event AddressAdded(address indexed addr);
    event AddressRemoved(address indexed addr);
    
    // 添加地址到数组（优化：检查重复，避免重复添加）
    function addAddress(address _addr) public {
        // 确保地址不为零地址
        require(_addr != address(0), "Cannot add zero address");
        
        // 检查地址是否已存在
        if (addressToIndex[_addr] == 0) {
            addressArray.push(_addr);
            // 存储索引（+1，因为我们用0表示不存在）
            addressToIndex[_addr] = addressArray.length;
            emit AddressAdded(_addr);
        }
    }
    
    // 批量添加地址（优化：使用calldata而不是memory，节省gas）
    function batchAddAddresses(address[] calldata _addrs) public {
        for (uint256 i = 0; i < _addrs.length; i++) {
            if (_addrs[i] != address(0) && addressToIndex[_addrs[i]] == 0) {
                addressArray.push(_addrs[i]);
                addressToIndex[_addrs[i]] = addressArray.length;
                emit AddressAdded(_addrs[i]);
            }
        }
    }
    
    // 获取当前数组
    function getAddressArray() public view returns (address[] memory) {
        return addressArray;
    }
    
    // 计算地址数值总和（优化：使用unchecked块减少gas消耗）
    function sumAddresses(address[] calldata _addresses) public pure returns (uint256) {
        uint256 sum = 0;
        uint256 length = _addresses.length;
        
        // 使用unchecked块，因为我们确定这个加法不会溢出
        // 在Solidity 0.8.0+中，这可以节省大量gas
        unchecked {
            for (uint256 i = 0; i < length; i++) {
                sum += uint256(uint160(_addresses[i]));
            }
        }
        return sum;
    }
    
    // 获取当前存储的地址数组总和
    function getCurrentSum() public view returns (uint256) {
        uint256 sum = 0;
        uint256 length = addressArray.length;
        
        unchecked {
            for (uint256 i = 0; i < length; i++) {
                sum += uint256(uint160(addressArray[i]));
            }
        }
        return sum;
    }
    
    // 删除特定索引的元素并调整数组长度（优化：更新映射）
    function removeAddressByIndex(uint256 _index) public {
        require(_index < addressArray.length, "Index out of bounds");
        
        address addressToRemove = addressArray[_index];
        
        // 将最后一个元素移到要删除的位置
        if (_index < addressArray.length - 1) {
            address lastAddress = addressArray[addressArray.length - 1];
            addressArray[_index] = lastAddress;
            // 更新移动的地址的索引
            addressToIndex[lastAddress] = _index + 1; // +1因为我们的索引从1开始
        }
        
        // 删除最后一个元素
        addressArray.pop();
        // 从映射中删除
        delete addressToIndex[addressToRemove];
        
        emit AddressRemoved(addressToRemove);
    }
    
    // 删除特定地址（优化：使用映射直接查找，不需要循环）
    function removeAddress(address _addr) public returns (bool) {
        uint256 index = addressToIndex[_addr];
        
        // 如果地址存在（索引不为0）
        if (index > 0) {
            // 因为我们的索引从1开始，所以需要-1
            removeAddressByIndex(index - 1);
            return true;
        }
        
        return false;
    }
    
    // 检查地址是否在数组中
    function containsAddress(address _addr) public view returns (bool) {
        return addressToIndex[_addr] > 0;
    }
    
    // 获取数组长度
    function getArrayLength() public view returns (uint256) {
        return addressArray.length;
    }
}