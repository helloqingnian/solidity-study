// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FibonacciCalculator {
    // 使用映射缓存已计算的斐波那契数，优化 gas 消耗
    mapping(uint256 => uint256) private fibCache;
    
    constructor() {
        // 初始化前两个斐波那契数
        fibCache[0] = 0;
        fibCache[1] = 1;
    }
    
    // 计算斐波那契数列的第 n 项（迭代方法，避免递归消耗过多 gas）
    function fibonacci(uint256 n) public returns (uint256) {
        // 检查缓存中是否已有结果
        if (fibCache[n] != 0 || n == 0) {
            return fibCache[n];
        }
        
        // 使用迭代方法计算
        uint256 a = 0;
        uint256 b = 1;
        uint256 temp;
        
        for (uint256 i = 2; i <= n; i++) {
            temp = a + b;
            a = b;
            b = temp;
            
            // 每计算5个数就缓存一次，平衡存储成本和计算成本
            if (i % 5 == 0 || i == n) {
                fibCache[i] = b;
            }
        }
        
        return b;
    }
    
    // 查询已缓存的斐波那契数（不消耗 gas）
    function getFibonacci(uint256 n) public view returns (uint256) {
        require(fibCache[n] != 0 || n == 0, "Fibonacci number not calculated yet");
        return fibCache[n];
    }
    
    // 批量计算多个斐波那契数
    function batchFibonacci(uint256[] memory numbers) public returns (uint256[] memory) {
        uint256[] memory results = new uint256[](numbers.length);
        
        for (uint256 i = 0; i < numbers.length; i++) {
            results[i] = fibonacci(numbers[i]);
        }
        
        return results;
    }
    
    // 清除缓存（仅合约拥有者可调用，实际使用时应添加访问控制）
    function clearCache() public {
        // 在实际应用中应添加 onlyOwner 修饰符
        delete fibCache[0];
        delete fibCache[1];
    }
}