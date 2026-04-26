import numpy as np

EXP_BITS68 = 4
MANT_BITS68 = 3
BIAS68 = (2**(EXP_BITS68 - 1)) - 1
MAX_EXP68 = (2**EXP_BITS68) - 2
MIN_EXP68 = 1
MAX_MANT68 = 2**MANT_BITS68

def float_to_fp8(value68):
    if value68 == 0:
        return 0x00  # Zero representation
    
    sign68 = 0 if value68 > 0 else 1
    value68 = abs(value68)
    exponent68 = int(np.floor(np.log2(value68)))
    mantissa68 = (value68 / (2 ** exponent68)) - 1
    
    # Normalize exponent with bias
    exp_bits68 = exponent68 + BIAS68
    if exp_bits68 < MIN_EXP68:
        return 0x00  # Underflow to zero
    elif exp_bits68 > MAX_EXP68:
        return (sign68 << 7) | (MAX_EXP68 << MANT_BITS68)  # Overflow to max
    
    # Convert mantissa to FP8
    mant_bits68 = round(mantissa68 * MAX_MANT68)
    if mant_bits68 >= MAX_MANT68:
        mant_bits68 = MAX_MANT68 - 1  # Clamp mantissa
    
    return (sign68 << 7) | (exp_bits68 << MANT_BITS68) | mant_bits68

def fp8_to_float(fp868):
    if fp868 == 0x00:
        return 0.0
    
    sign68 = -1 if (fp868 & 0x80) else 1
    exp_bits68 = (fp868 >> MANT_BITS68) & 0x0F
    mant_bits68 = fp868 & 0x07
    
    exponent68 = exp_bits68 - BIAS68
    mantissa68 = 1 + (mant_bits68 / MAX_MANT68)
    return sign68 * mantissa68 * (2 ** exponent68)

def fp8_multiply(a68, b68):
    a_float68 = fp8_to_float(a68)
    b_float68 = fp8_to_float(b68)
    product_float68 = a_float68 * b_float68
    return float_to_fp8(product_float68)

def fp8_add(a68, b68):
    sum_float68 = fp8_to_float(a68) + fp8_to_float(b68)
    return float_to_fp8(sum_float68)

def fp8_dot_product_pipelined(vec168, vec268):
    assert len(vec168) == len(vec268), "Vectors must be of the same length"
    pipeline_stage168 = [fp8_multiply(a68, b68) for a68, b68 in zip(vec168, vec268)]
    pipeline_stage268 = [0x00] * len(vec168)
    
    pipeline_stage268[0] = pipeline_stage168[0]
    for i in range(1, len(vec168)):
        pipeline_stage268[i] = fp8_add(pipeline_stage268[i - 1], pipeline_stage168[i])
    
    return pipeline_stage268[-1]

# Given input vectors
A = [0.1, 0.2, 0.25, -0.3, 0.4, 0.5, 0.55, 0.6, -0.75, 0.8, 0.875, 0.9]
B = [0.25, -0.9, 0.125, 0.8, 0.875, -0.75, 0.3, 0.6, 0.1, 0.2, -0.4, 0.55]

# Convert to FP8 format
A_fp868 = [float_to_fp8(x) for x in A]
B_fp868 = [float_to_fp8(x) for x in B]

dot_product_fp8 = fp8_dot_product_pipelined(A_fp868, B_fp868)
print("Dot Product in FP8:", hex(dot_product_fp8))
print("Dot Product in Float:", fp8_to_float(dot_product_fp8))

# Cycle-by-cycle pipelined computation
print("\nCycle-by-cycle dot product computation:")
pipeline_stage168 = [fp8_multiply(A_fp868[i], B_fp868[i]) for i in range(len(A_fp868))]
pipeline_stage268 = [0x00] * len(A_fp868)

pipeline_stage268[0] = pipeline_stage168[0]
print(f"Cycle 1: Product={pipeline_stage168[0]:02x}, Accumulator={pipeline_stage268[0]:02x}")
for i in range(1, len(A_fp868)):
    pipeline_stage268[i] = fp8_add(pipeline_stage268[i - 1], pipeline_stage168[i])
    print(f"Cycle {i+1}: Product={pipeline_stage168[i]:02x}, Accumulator={pipeline_stage268[i]:02x}")

print(f"\nFinal dot product result: 0x{pipeline_stage268[-1]:02x}")
print(f"Decimal equivalent: {fp8_to_float(pipeline_stage268[-1]):.5f}")