# ⏳ TimeLock Smart Contract

## 📌 Overview
This smart contract implements a **time-locked wallet** in Solidity.  
- Users can **create an account**, deposit (lock) ETH, and withdraw (unlock) only after **30 days**.  
- Prevents early withdrawals and ensures funds remain locked until the unlock time.  

---

## 🚀 Features
- ✅ **User registration** with name.  
- ✅ **Lock ETH** for 30 days.  
- ✅ **Unlock & withdraw ETH** only after lock period ends.  
- ✅ **One wallet per user (msg.sender)**.  