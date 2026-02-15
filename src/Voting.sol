// SPDX-License-Identifier: MIT 

pragma solidity ^0.8.0;

contract Voting {

    struct Proposal {
        uint id;
        string title;
        uint voteCount;
        bool active;
    }

    Proposal[] public proposals;

    mapping(address => uint)  public votes;

    address public owner;

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    event ProposalCreated(uint id, string title);
    event Voted(address voter, uint proposalId);
    event ProposalClosed(uint id);

    constructor() {
        owner = msg.sender;
    }

    function createProposal(string memory title) public onlyOwner  {
        proposals.push(Proposal(proposals.length, title, 0, true));

        emit ProposalCreated(proposals.length - 1, title);
    }

    function vote(uint id) public {
        require(proposals[id].active, "Proposal is not active");
        require(votes[msg.sender] == 0, "You have already voted");
        proposals[id].voteCount++;
        votes[msg.sender] = id;

        emit Voted(msg.sender, id);
    }

    function closeProposal(uint id) public onlyOwner {
        proposals[id].active = false;

        emit ProposalClosed(id);
    }
}