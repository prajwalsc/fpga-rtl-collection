import matplotlib.pyplot as plt

# Data from Report.txt
# Group 1: Varying Cache Size (block size = 32, assoc = 4)
cache_sizes = [16384, 32768, 65536, 131072]
miss_rates_1 = [0.133557, 0.094725, 0.064435, 0.047911]

# Group 2: Varying Block Size (cache = 8192, assoc = 4)
block_sizes = [16, 32, 64, 128]
miss_rates_2 = [0.170995, 0.189599, 0.209972, 0.247867]

# Group 3: Varying Associativity (cache = 8192, block = 32)
associativities = [1, 2, 4, 8, 256]
miss_rates_3 = [0.143634, 0.156604, 0.189599, 0.224965, 0.794085]

# Plot Graph 1: Miss Rate vs. Cache Size
plt.figure()
plt.plot([s // 1024 for s in cache_sizes], miss_rates_1, marker='o')
plt.title("Miss Rate vs. Cache Size")
plt.xlabel("Cache Size (KB)")
plt.ylabel("Miss Rate")
plt.grid(True)
plt.tight_layout()
plt.show()

# Plot Graph 2: Miss Rate vs. Block Size
plt.figure()
plt.plot(block_sizes, miss_rates_2, marker='o')
plt.title("Miss Rate vs. Block Size")
plt.xlabel("Block Size (Bytes)")
plt.ylabel("Miss Rate")
plt.grid(True)
plt.tight_layout()
plt.show()

# Plot Graph 3: Miss Rate vs. Associativity
plt.figure()
plt.plot(associativities, miss_rates_3, marker='o')
plt.title("Miss Rate vs. Associativity")
plt.xlabel("Associativity (Ways)")
plt.ylabel("Miss Rate")
plt.grid(True)
plt.tight_layout()
plt.show()
