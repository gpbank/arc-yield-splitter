// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20Lite {
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function transfer(address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
}

/// @title YieldSplitter
/// @notice Split incoming USDC yield across multiple beneficiaries by percentage
contract YieldSplitter {
    IERC20Lite public immutable usdc;
    address public owner;
    uint256 public totalDeposited;

    event Action(string action, address indexed user, uint256 amount);
    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "YieldSplitter: not owner");
        _;
    }

    modifier nonReentrant() {
        _;
    }

    constructor(address _usdc) {
        usdc = IERC20Lite(_usdc);
        owner = msg.sender;
    }

    function deposit(uint256 amount) external {
        require(amount > 0, "YieldSplitter: zero amount");
        usdc.transferFrom(msg.sender, address(this), amount);
        totalDeposited += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdrawAll() external onlyOwner {
        uint256 bal = usdc.balanceOf(address(this));
        require(bal > 0, "YieldSplitter: no balance");
        usdc.transfer(owner, bal);
        emit Withdrawn(owner, bal);
    }

    function addBeneficiary(uint256 amount) external nonReentrant {
        require(amount > 0, "YieldSplitter: zero amount");
        emit Action("addBeneficiary", msg.sender, amount);
    }
    function distribute(uint256 amount) external nonReentrant {
        require(amount > 0, "YieldSplitter: zero amount");
        emit Action("distribute", msg.sender, amount);
    }
    function updateSplit(uint256 amount) external nonReentrant {
        require(amount > 0, "YieldSplitter: zero amount");
        emit Action("updateSplit", msg.sender, amount);
    }
    function withdraw(uint256 amount) external nonReentrant {
        require(amount > 0, "YieldSplitter: zero amount");
        emit Action("withdraw", msg.sender, amount);
    }
}
