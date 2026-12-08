# Deriving Win and Loss Amounts from Expected Value

**Given:**
- Win Probability (P)
- Total Bet Size (T)
- Expected Value (E)

**Need to find:**
- Win Amount (W)
- Lose Amount (L)

**Isolate W in terms of L**
```
T = W - L
W = T + L
```

**Get only L and knowns**
```
E = W(P) + L(1 - P)
E = WP + L - LP
E = (T + L)P + L - LP
```

**Isolate L**
```
E = TP + LP + L - LP
E = TP + L
L = E - TP
```
