// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract WhitelistManager {
    // 使用映射来快速检查地址是否在白名单中
    mapping(address => bool) private whitelist;
    
    // 存储所有白名单地址的数组
    address[] private whitelistArray;
    
    // 事件
    event AddedToWhitelist(address indexed account);
    event RemovedFromWhitelist(address indexed account);
    event BatchAddedToWhitelist(uint256 count);
    
    // 检查地址是否在白名单中
    function isWhitelisted(address _addr) public view returns (bool) {
        return whitelist[_addr];
    }
    
    // 添加单个地址到白名单
    function addToWhitelist(address _addr) public {
        if (!whitelist[_addr]) {
            whitelist[_addr] = true;
            whitelistArray.push(_addr);
            emit AddedToWhitelist(_addr);
        }
    }
    
    // 批量添加白名单地址
    function batchAddToWhitelist(address[] calldata _addrs) public {
        uint256 addedCount = 0;
        
        for (uint256 i = 0; i < _addrs.length; i++) {
            if (!whitelist[_addrs[i]]) {
                whitelist[_addrs[i]] = true;
                whitelistArray.push(_addrs[i]);
                addedCount++;
                emit AddedToWhitelist(_addrs[i]);
            }
        }
        
        if (addedCount > 0) {
            emit BatchAddedToWhitelist(addedCount);
        }
    }
    
    // 从白名单中移除地址
    function removeFromWhitelist(address _addr) public {
        if (whitelist[_addr]) {
            whitelist[_addr] = false;
            
            // 从数组中移除地址
            for (uint256 i = 0; i < whitelistArray.length; i++) {
                if (whitelistArray[i] == _addr) {
                    // 将最后一个元素移到要删除的位置，然后删除最后一个元素
                    if (i < whitelistArray.length - 1) {
                        whitelistArray[i] = whitelistArray[whitelistArray.length - 1];
                    }
                    whitelistArray.pop();
                    break;
                }
            }
            
            emit RemovedFromWhitelist(_addr);
        }
    }
    
    // 获取白名单地址数组
    function getWhitelistArray() public view returns (address[] memory) {
        return whitelistArray;
    }
    
    // 获取白名单地址数量
    function getWhitelistCount() public view returns (uint256) {
        return whitelistArray.length;
    }
    
    // 检查数组中是否存在重复元素
    function hasDuplicates(uint256[] memory _array) public pure returns (bool) {
        if (_array.length <= 1) {
            return false;
        }
        
        // 对于所有数组大小，使用嵌套循环检查
        // 虽然时间复杂度为 O(n²)，但在 Solidity 中这通常比使用映射更省 gas
        for (uint256 i = 0; i < _array.length - 1; i++) {
            for (uint256 j = i + 1; j < _array.length; j++) {
                if (_array[i] == _array[j]) {
                    return true;
                }
            }
        }
        return false;
    }
    
    // 计算数组中所有偶数的和
    function sumEvenNumbers(uint256[] memory _array) public pure returns (uint256) {
        uint256 sum = 0;
        
        for (uint256 i = 0; i < _array.length; i++) {
            // 检查是否为偶数
            if (_array[i] % 2 == 0) {
                sum += _array[i];
            }
        }
        
        return sum;
    }
}