
### SLOT 0
741a3b10: push ebp
741a3b11: mov ebp, esp
741a3b13: push ebx
741a3b14: push esi
741a3b15: push edi
741a3b16: cmp dword ptr [ebp + 8], 0
741a3b1a: jne 0x741a3b29
741a3b20: mov ax, 0xffff
741a3b24: jmp 0x741a3b7e
741a3b29: mov eax, dword ptr [ebp + 0x10]
741a3b2c: and eax, 0xffff
741a3b31: cmp eax, 2
741a3b34: jne 0x741a3b4f
741a3b3a: push -1
741a3b3c: push 1
741a3b3e: mov eax, dword ptr [ebp + 0xc]
741a3b41: push eax
741a3b42: mov ecx, dword ptr [ebp + 8]
741a3b45: call 0x741a28e1
741a3b4a: jmp 0x741a3b7e
741a3b4f: mov eax, dword ptr [ebp + 0x10]
741a3b52: and eax, 0xffff
741a3b57: cmp eax, 1
741a3b5a: jne 0x741a3b75
741a3b60: push 1
741a3b62: push -1
741a3b64: mov eax, dword ptr [ebp + 0xc]
741a3b67: push eax
741a3b68: mov ecx, dword ptr [ebp + 8]
741a3b6b: call 0x741a28e1
741a3b70: jmp 0x741a3b7e
741a3b75: mov ax, 0xffff
741a3b79: jmp 0x741a3b7e
741a3b7e: pop edi
741a3b7f: pop esi
741a3b80: pop ebx
741a3b81: leave 
741a3b82: ret 0xc

### SLOT 7
741a3b85: push ebp
741a3b86: mov ebp, esp
741a3b88: push -1
741a3b8a: push 0x741a3cb7
741a3b8f: mov eax, dword ptr fs:[0]
741a3b95: push eax
741a3b96: mov dword ptr fs:[0], esp
741a3b9d: sub esp, 0x14
741a3ba0: push ebx
741a3ba1: push esi
741a3ba2: push edi
741a3ba3: mov ecx, 0x741c15c8
741a3ba8: call 0x741a1ec0
741a3bad: test eax, eax
741a3baf: jne 0x741a3bbc
741a3bb5: xor eax, eax
741a3bb7: jmp 0x741a3cc1
741a3bbc: mov ecx, 0x741c15c8
741a3bc1: call 0x741a4910
741a3bc6: cmp eax, 1
741a3bc9: jne 0x741a3bd6
741a3bcf: xor eax, eax
741a3bd1: jmp 0x741a3cc1
741a3bd6: push 0x1e3
741a3bdb: call 0x741b6150
741a3be0: add esp, 4
741a3be3: mov dword ptr [ebp - 0x14], eax
741a3be6: mov dword ptr [ebp - 4], 0
741a3bed: cmp dword ptr [ebp - 0x14], 0
741a3bf1: je 0x741a3c32
741a3bf7: mov eax, dword ptr [ebp + 0x24]
741a3bfa: push eax
741a3bfb: mov eax, dword ptr [ebp + 0x20]
741a3bfe: push eax
741a3bff: mov eax, dword ptr [ebp + 0x1c]
741a3c02: push eax
741a3c03: mov eax, dword ptr [ebp + 0x18]
741a3c06: push eax
741a3c07: mov eax, dword ptr [ebp + 0x14]
741a3c0a: push eax
741a3c0b: mov eax, dword ptr [ebp + 0x10]
741a3c0e: push eax
741a3c0f: mov eax, dword ptr [ebp + 0xc]
741a3c12: push eax
741a3c13: mov ecx, 0x741c15c8
741a3c18: call 0x741a49e0
741a3c1d: push eax
741a3c1e: mov eax, dword ptr [ebp + 8]
741a3c21: push eax
741a3c22: mov ecx, dword ptr [ebp - 0x14]
741a3c25: call 0x741a2003
741a3c2a: mov dword ptr [ebp - 0x18], eax
741a3c2d: jmp 0x741a3c39
741a3c32: mov dword ptr [ebp - 0x18], 0
741a3c39: mov dword ptr [ebp - 4], 0xffffffff
741a3c40: mov eax, dword ptr [ebp - 0x18]
741a3c43: mov dword ptr [ebp - 0x10], eax
741a3c46: mov ecx, dword ptr [ebp - 0x10]
741a3c49: call 0x741a46c0
741a3c4e: test eax, eax
741a3c50: je 0x741a3c68
741a3c56: mov ecx, 0x741c15c8
741a3c5b: call 0x741a1ec0
741a3c60: test eax, eax
741a3c62: jne 0x741a3c94
741a3c68: mov eax, dword ptr [ebp - 0x10]
741a3c6b: mov dword ptr [ebp - 0x20], eax
741a3c6e: mov eax, dword ptr [ebp - 0x20]
741a3c71: mov dword ptr [ebp - 0x1c], eax
741a3c74: cmp dword ptr [ebp - 0x1c], 0
741a3c78: je 0x741a3c8d
741a3c7e: push 1
741a3c80: mov ecx, dword ptr [ebp - 0x1c]
741a3c83: call 0x741a4640
741a3c88: jmp 0x741a3c8d
741a3c8d: xor eax, eax
741a3c8f: jmp 0x741a3cc1
741a3c94: mov eax, dword ptr [ebp - 0x10]
741a3c97: push eax
741a3c98: mov ecx, 0x741c15c8
741a3c9d: call 0x741a4a30
741a3ca2: mov eax, dword ptr [ebp - 0x10]
741a3ca5: jmp 0x741a3cc1
741a3caa: mov eax, dword ptr [ebp - 0x14]
741a3cad: push eax
741a3cae: call 0x741b6140
741a3cb3: add esp, 4
741a3cb6: ret 
741a3cb7: mov eax, 0x741bdc88
741a3cbc: jmp 0x741b5f10
741a3cc1: mov ecx, dword ptr [ebp - 0xc]
741a3cc4: mov dword ptr fs:[0], ecx
741a3ccb: pop edi
741a3ccc: pop esi
741a3ccd: pop ebx
741a3cce: leave 
741a3ccf: ret 0x20

### SLOT 6
741a3cd2: push ebp
741a3cd3: mov ebp, esp
741a3cd5: sub esp, 0x44
741a3cd8: push ebx
741a3cd9: push esi
741a3cda: push edi
741a3cdb: mov dword ptr [ebp - 0x40], 0
741a3ce2: mov ecx, 0x741c15c8
741a3ce7: call 0x741a1ec0
741a3cec: test eax, eax
741a3cee: jne 0x741a3cfb
741a3cf4: xor eax, eax
741a3cf6: jmp 0x741a3f24
741a3cfb: mov ecx, 0x741c15c8
741a3d00: call 0x741a4910
741a3d05: cmp eax, 1
741a3d08: jne 0x741a3d15
741a3d0e: xor eax, eax
741a3d10: jmp 0x741a3f24
741a3d15: mov eax, dword ptr [ebp + 8]
741a3d18: mov dword ptr [ebp - 0x3c], eax
741a3d1b: push 0x100
741a3d20: mov eax, dword ptr [ebp + 0xc]
741a3d23: and eax, 0xffff
741a3d28: push eax
741a3d29: mov eax, dword ptr [ebp - 0x3c]
741a3d2c: push eax
741a3d2d: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a3d33: mov dword ptr [ebp - 0xc], eax
741a3d36: cmp dword ptr [ebp - 0xc], 0
741a3d3a: jne 0x741a3d66
741a3d40: lea eax, [ebp - 0x3c]
741a3d43: push eax
741a3d44: mov eax, dword ptr [ebp + 0xc]
741a3d47: push eax
741a3d48: mov ecx, 0x741c15c8
741a3d4d: call 0x741a9e49
741a3d52: mov dword ptr [ebp - 0xc], eax
741a3d55: cmp dword ptr [ebp - 0xc], 0
741a3d59: jne 0x741a3d66
741a3d5f: xor eax, eax
741a3d61: jmp 0x741a3f24
741a3d66: mov eax, dword ptr [ebp - 0xc]
741a3d69: push eax
741a3d6a: mov eax, dword ptr [ebp - 0x3c]
741a3d6d: push eax
741a3d6e: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a3d74: mov dword ptr [ebp - 0x40], eax
741a3d77: cmp dword ptr [ebp - 0x40], 0
741a3d7b: jne 0x741a3d88
741a3d81: xor eax, eax
741a3d83: jmp 0x741a3f24
741a3d88: mov eax, dword ptr [ebp - 0x40]
741a3d8b: push eax
741a3d8c: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a3d92: mov dword ptr [ebp - 4], eax
741a3d95: cmp dword ptr [ebp - 4], 0
741a3d99: jne 0x741a3da6
741a3d9f: xor eax, eax
741a3da1: jmp 0x741a3f24
741a3da6: mov eax, dword ptr [ebp - 4]
741a3da9: mov ax, word ptr [eax]
741a3dac: mov word ptr [ebp - 0x34], ax
741a3db0: mov eax, dword ptr [ebp - 4]
741a3db3: mov ax, word ptr [eax + 2]
741a3db7: mov word ptr [ebp - 0x10], ax
741a3dbb: mov eax, dword ptr [ebp - 4]
741a3dbe: add eax, 4
741a3dc1: mov dword ptr [ebp - 0x30], eax
741a3dc4: mov dword ptr [ebp - 8], 0
741a3dcb: mov dword ptr [ebp - 0x24], 0
741a3dd2: push 0x101
741a3dd7: mov eax, dword ptr [ebp - 0x34]
741a3dda: and eax, 0xffff
741a3ddf: push eax
741a3de0: mov eax, dword ptr [ebp - 0x3c]
741a3de3: push eax
741a3de4: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a3dea: mov dword ptr [ebp - 8], eax
741a3ded: cmp dword ptr [ebp - 8], 0
741a3df1: je 0x741a3e29
741a3df7: mov eax, dword ptr [ebp - 8]
741a3dfa: push eax
741a3dfb: mov eax, dword ptr [ebp - 0x3c]
741a3dfe: push eax
741a3dff: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a3e05: mov dword ptr [ebp - 0x24], eax
741a3e08: cmp dword ptr [ebp - 0x24], 0
741a3e0c: je 0x741a3e29
741a3e12: mov eax, dword ptr [ebp - 0x24]
741a3e15: push eax
741a3e16: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a3e1c: mov dword ptr [ebp - 0x14], eax
741a3e1f: cmp dword ptr [ebp - 0x14], 0
741a3e23: jne 0x741a3e3a
741a3e29: mov eax, dword ptr [ebp - 0x40]
741a3e2c: push eax
741a3e2d: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a3e33: xor eax, eax
741a3e35: jmp 0x741a3f24
741a3e3a: mov dword ptr [ebp - 0x2c], 0
741a3e41: mov eax, dword ptr [ebp - 0x14]
741a3e44: xor ecx, ecx
741a3e46: mov cx, word ptr [eax + 2]
741a3e4a: test ecx, ecx
741a3e4c: je 0x741a3e69
741a3e52: mov eax, dword ptr [ebp - 0x14]
741a3e55: mov ax, word ptr [eax + 2]
741a3e59: mov word ptr [ebp - 0x1c], ax
741a3e5d: mov dword ptr [ebp - 0x2c], 1
741a3e64: jmp 0x741a3e73
741a3e69: mov eax, dword ptr [ebp - 0x14]
741a3e6c: mov ax, word ptr [eax]
741a3e6f: mov word ptr [ebp - 0x1c], ax
741a3e73: mov eax, dword ptr [ebp - 0x14]
741a3e76: mov ax, word ptr [eax + 8]
741a3e7a: mov word ptr [ebp - 0x18], ax
741a3e7e: mov eax, dword ptr [ebp - 0x14]
741a3e81: mov ax, word ptr [eax + 0xa]
741a3e85: mov word ptr [ebp - 0x28], ax
741a3e89: mov eax, dword ptr [ebp - 0x14]
741a3e8c: mov eax, dword ptr [eax + 4]
741a3e8f: mov dword ptr [ebp - 0x38], eax
741a3e92: mov eax, dword ptr [ebp - 0x2c]
741a3e95: push eax
741a3e96: mov eax, dword ptr [ebp - 0x30]
741a3e99: push eax
741a3e9a: mov eax, dword ptr [ebp - 0x10]
741a3e9d: push eax
741a3e9e: mov eax, dword ptr [ebp - 0x38]
741a3ea1: push eax
741a3ea2: mov eax, dword ptr [ebp - 0x28]
741a3ea5: push eax
741a3ea6: mov eax, dword ptr [ebp - 0x18]
741a3ea9: push eax
741a3eaa: mov eax, dword ptr [ebp - 0x1c]
741a3ead: push eax
741a3eae: mov eax, dword ptr [ebp - 0x3c]
741a3eb1: push eax
741a3eb2: call 0x741a3b85
741a3eb7: mov dword ptr [ebp - 0x20], eax
741a3eba: cmp dword ptr [ebp - 0x20], 0
741a3ebe: je 0x741a3f1c
741a3ec4: mov word ptr [ebp - 0x44], 0
741a3eca: jmp 0x741a3ed3
741a3ecf: inc word ptr [ebp - 0x44]
741a3ed3: mov eax, dword ptr [ebp - 0x28]
741a3ed6: and eax, 0xffff
741a3edb: mov ecx, dword ptr [ebp - 0x44]
741a3ede: and ecx, 0xffff
741a3ee4: cmp eax, ecx
741a3ee6: jle 0x741a3f1c
741a3eec: mov eax, dword ptr [ebp - 0x44]
741a3eef: and eax, 0xffff
741a3ef4: mov ecx, dword ptr [ebp - 0x14]
741a3ef7: mov ax, word ptr [ecx + eax*4 + 0xe]
741a3efc: push eax
741a3efd: mov eax, dword ptr [ebp - 0x44]
741a3f00: and eax, 0xffff
741a3f05: mov ecx, dword ptr [ebp - 0x14]
741a3f08: mov ax, word ptr [ecx + eax*4 + 0xc]
741a3f0d: push eax
741a3f0e: mov eax, dword ptr [ebp - 0x20]
741a3f11: push eax
741a3f12: call 0x741a3b10
741a3f17: jmp 0x741a3ecf
741a3f1c: mov eax, dword ptr [ebp - 0x20]
741a3f1f: jmp 0x741a3f24
741a3f24: pop edi
741a3f25: pop esi
741a3f26: pop ebx
741a3f27: leave 
741a3f28: ret 8

### SLOT 18
741a3f2b: push ebp
741a3f2c: mov ebp, esp
741a3f2e: sub esp, 4
741a3f31: push ebx
741a3f32: push esi
741a3f33: push edi
741a3f34: mov ecx, 0x741c15c8
741a3f39: call 0x741a1ec0
741a3f3e: test eax, eax
741a3f40: jne 0x741a3f4d
741a3f46: xor eax, eax
741a3f48: jmp 0x741a3f9f
741a3f4d: mov ecx, 0x741c15c8
741a3f52: call 0x741a4910
741a3f57: cmp eax, 1
741a3f5a: jne 0x741a3f67
741a3f60: xor eax, eax
741a3f62: jmp 0x741a3f9f
741a3f67: mov eax, dword ptr [ebp + 0xc]
741a3f6a: push eax
741a3f6b: mov eax, dword ptr [ebp + 8]
741a3f6e: push eax
741a3f6f: call 0x741a3cd2
741a3f74: mov dword ptr [ebp - 4], eax
741a3f77: cmp dword ptr [ebp - 4], 0
741a3f7b: jne 0x741a3f88
741a3f81: xor eax, eax
741a3f83: jmp 0x741a3f9f
741a3f88: mov eax, dword ptr [ebp + 0x10]
741a3f8b: push eax
741a3f8c: push 0
741a3f8e: mov eax, dword ptr [ebp - 4]
741a3f91: push eax
741a3f92: call 0x741a43e1
741a3f97: mov eax, dword ptr [ebp - 4]
741a3f9a: jmp 0x741a3f9f
741a3f9f: pop edi
741a3fa0: pop esi
741a3fa1: pop ebx
741a3fa2: leave 
741a3fa3: ret 0xc

### SLOT 17
741a3fa6: push ebp
741a3fa7: mov ebp, esp
741a3fa9: push -1
741a3fab: push 0x741a425c
741a3fb0: mov eax, dword ptr fs:[0]
741a3fb6: push eax
741a3fb7: mov dword ptr fs:[0], esp
741a3fbe: sub esp, 0x3c
741a3fc1: push ebx
741a3fc2: push esi
741a3fc3: push edi
741a3fc4: mov dword ptr [ebp - 0x20], 0
741a3fcb: mov ecx, 0x741c15c8
741a3fd0: call 0x741a1ec0
741a3fd5: test eax, eax
741a3fd7: jne 0x741a3fe4
741a3fdd: xor eax, eax
741a3fdf: jmp 0x741a4266
741a3fe4: mov ecx, 0x741c15c8
741a3fe9: call 0x741a4910
741a3fee: cmp eax, 1
741a3ff1: jne 0x741a3ffe
741a3ff7: xor eax, eax
741a3ff9: jmp 0x741a4266
741a3ffe: mov dword ptr [ebp - 0x38], 0
741a4005: mov dword ptr [ebp - 0x24], 0
741a400c: mov dword ptr [ebp - 0x1c], 0
741a4013: mov dword ptr [ebp - 0x10], 0
741a401a: mov dword ptr [ebp - 0x18], 0
741a4021: mov dword ptr [ebp - 0x34], 0
741a4028: mov eax, dword ptr [ebp + 8]
741a402b: mov dword ptr [ebp - 0x34], eax
741a402e: push 0x100
741a4033: mov eax, dword ptr [ebp + 0xc]
741a4036: and eax, 0xffff
741a403b: push eax
741a403c: mov eax, dword ptr [ebp - 0x34]
741a403f: push eax
741a4040: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a4046: mov dword ptr [ebp - 0x14], eax
741a4049: cmp dword ptr [ebp - 0x14], 0
741a404d: jne 0x741a4079
741a4053: lea eax, [ebp - 0x34]
741a4056: push eax
741a4057: mov eax, dword ptr [ebp + 0xc]
741a405a: push eax
741a405b: mov ecx, 0x741c15c8
741a4060: call 0x741a9e49
741a4065: mov dword ptr [ebp - 0x14], eax
741a4068: cmp dword ptr [ebp - 0x14], 0
741a406c: jne 0x741a4079
741a4072: xor eax, eax
741a4074: jmp 0x741a4266
741a4079: mov eax, dword ptr [ebp - 0x14]
741a407c: push eax
741a407d: mov eax, dword ptr [ebp - 0x34]
741a4080: push eax
741a4081: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a4087: mov dword ptr [ebp - 0x38], eax
741a408a: cmp dword ptr [ebp - 0x38], 0
741a408e: jne 0x741a409b
741a4094: xor eax, eax
741a4096: jmp 0x741a4266
741a409b: mov eax, dword ptr [ebp - 0x38]
741a409e: push eax
741a409f: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a40a5: mov dword ptr [ebp - 0x10], eax
741a40a8: cmp dword ptr [ebp - 0x10], 0
741a40ac: jne 0x741a40b9
741a40b2: xor eax, eax
741a40b4: jmp 0x741a4266
741a40b9: mov eax, dword ptr [ebp - 0x10]
741a40bc: mov ax, word ptr [eax]
741a40bf: mov word ptr [ebp - 0x30], ax
741a40c3: push 0x101
741a40c8: mov eax, dword ptr [ebp - 0x30]
741a40cb: and eax, 0xffff
741a40d0: push eax
741a40d1: mov eax, dword ptr [ebp - 0x34]
741a40d4: push eax
741a40d5: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a40db: mov dword ptr [ebp - 0x18], eax
741a40de: cmp dword ptr [ebp - 0x18], 0
741a40e2: je 0x741a411a
741a40e8: mov eax, dword ptr [ebp - 0x18]
741a40eb: push eax
741a40ec: mov eax, dword ptr [ebp - 0x34]
741a40ef: push eax
741a40f0: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a40f6: mov dword ptr [ebp - 0x24], eax
741a40f9: cmp dword ptr [ebp - 0x24], 0
741a40fd: je 0x741a411a
741a4103: mov eax, dword ptr [ebp - 0x24]
741a4106: push eax
741a4107: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a410d: mov dword ptr [ebp - 0x1c], eax
741a4110: cmp dword ptr [ebp - 0x1c], 0
741a4114: jne 0x741a412b
741a411a: mov eax, dword ptr [ebp - 0x38]
741a411d: push eax
741a411e: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a4124: xor eax, eax
741a4126: jmp 0x741a4266
741a412b: mov dword ptr [ebp - 0x28], 0
741a4132: mov eax, dword ptr [ebp - 0x1c]
741a4135: xor ecx, ecx
741a4137: mov cx, word ptr [eax + 2]
741a413b: test ecx, ecx
741a413d: je 0x741a415a
741a4143: mov eax, dword ptr [ebp - 0x1c]
741a4146: mov ax, word ptr [eax + 2]
741a414a: mov word ptr [ebp - 0x2c], ax
741a414e: mov dword ptr [ebp - 0x28], 1
741a4155: jmp 0x741a4164
741a415a: mov eax, dword ptr [ebp - 0x1c]
741a415d: mov ax, word ptr [eax]
741a4160: mov word ptr [ebp - 0x2c], ax
741a4164: push 0x1c
741a4166: call 0x741b6150
741a416b: add esp, 4
741a416e: mov dword ptr [ebp - 0x3c], eax
741a4171: mov dword ptr [ebp - 4], 0
741a4178: cmp dword ptr [ebp - 0x3c], 0
741a417c: je 0x741a41b4
741a4182: mov eax, dword ptr [ebp + 0x10]
741a4185: push eax
741a4186: mov eax, dword ptr [ebp - 0x28]
741a4189: push eax
741a418a: mov eax, dword ptr [ebp - 0x1c]
741a418d: mov eax, dword ptr [eax + 4]
741a4190: push eax
741a4191: mov eax, dword ptr [ebp - 0x2c]
741a4194: push eax
741a4195: mov ecx, 0x741c15c8
741a419a: call 0x741a49e0
741a419f: push eax
741a41a0: mov eax, dword ptr [ebp - 0x34]
741a41a3: push eax
741a41a4: mov ecx, dword ptr [ebp - 0x3c]
741a41a7: call 0x741a1b30
741a41ac: mov dword ptr [ebp - 0x40], eax
741a41af: jmp 0x741a41bb
741a41b4: mov dword ptr [ebp - 0x40], 0
741a41bb: mov dword ptr [ebp - 4], 0xffffffff
741a41c2: mov eax, dword ptr [ebp - 0x40]
741a41c5: mov dword ptr [ebp - 0x20], eax
741a41c8: cmp dword ptr [ebp - 0x20], 0
741a41cc: je 0x741a41f4
741a41d2: mov ecx, 0x741c15c8
741a41d7: call 0x741a1ec0
741a41dc: test eax, eax
741a41de: je 0x741a41f4
741a41e4: mov ecx, dword ptr [ebp - 0x20]
741a41e7: call 0x741a48a0
741a41ec: test eax, eax
741a41ee: jne 0x741a4225
741a41f4: mov eax, dword ptr [ebp - 0x20]
741a41f7: mov dword ptr [ebp - 0x48], eax
741a41fa: mov eax, dword ptr [ebp - 0x48]
741a41fd: mov dword ptr [ebp - 0x44], eax
741a4200: cmp dword ptr [ebp - 0x44], 0
741a4204: je 0x741a4219
741a420a: push 1
741a420c: mov ecx, dword ptr [ebp - 0x44]
741a420f: call 0x741a4680
741a4214: jmp 0x741a4219
741a4219: mov dword ptr [ebp - 0x20], 0
741a4220: jmp 0x741a4233
741a4225: mov eax, dword ptr [ebp - 0x20]
741a4228: push eax
741a4229: mov ecx, 0x741c15c8
741a422e: call 0x741a4b00
741a4233: cmp dword ptr [ebp - 0x24], 0
741a4237: je 0x741a423d
741a423d: cmp dword ptr [ebp - 0x38], 0
741a4241: je 0x741a4247
741a4247: mov eax, dword ptr [ebp - 0x20]
741a424a: jmp 0x741a4266
741a424f: mov eax, dword ptr [ebp - 0x3c]
741a4252: push eax
741a4253: call 0x741b6140
741a4258: add esp, 4
741a425b: ret 
741a425c: mov eax, 0x741bdcb0
741a4261: jmp 0x741b5f10
741a4266: mov ecx, dword ptr [ebp - 0xc]
741a4269: mov dword ptr fs:[0], ecx
741a4270: pop edi
741a4271: pop esi
741a4272: pop ebx
741a4273: leave 
741a4274: ret 0xc

### SLOT 12
741a4277: push ebp
741a4278: mov ebp, esp
741a427a: push ebx
741a427b: push esi
741a427c: push edi
741a427d: cmp dword ptr [ebp + 8], 0
741a4281: jne 0x741a428c
741a4287: jmp 0x741a429b
741a428c: push 1
741a428e: mov ecx, dword ptr [ebp + 8]
741a4291: call 0x741a46e0
741a4296: jmp 0x741a429b
741a429b: pop edi
741a429c: pop esi
741a429d: pop ebx
741a429e: leave 
741a429f: ret 4

### SLOT 4
741a42a2: push ebp
741a42a3: mov ebp, esp
741a42a5: sub esp, 8
741a42a8: push ebx
741a42a9: push esi
741a42aa: push edi
741a42ab: cmp dword ptr [ebp + 8], 0
741a42af: jne 0x741a42ba
741a42b5: jmp 0x741a4316
741a42ba: lea eax, [ebp - 8]
741a42bd: push eax
741a42be: mov eax, dword ptr [ebp + 8]
741a42c1: push eax
741a42c2: call 0x741a44f6
741a42c7: sub dword ptr [ebp - 8], 0x7d0
741a42ce: sub dword ptr [ebp - 4], 0x7d0
741a42d5: lea eax, [ebp - 8]
741a42d8: push eax
741a42d9: mov eax, dword ptr [ebp + 8]
741a42dc: push eax
741a42dd: call 0x741a456c
741a42e2: push 0
741a42e4: mov ecx, dword ptr [ebp + 8]
741a42e7: call 0x741a46e0
741a42ec: push 1
741a42ee: mov ecx, dword ptr [ebp + 8]
741a42f1: call 0x741a2ea1
741a42f6: add dword ptr [ebp - 8], 0x7d0
741a42fd: add dword ptr [ebp - 4], 0x7d0
741a4304: lea eax, [ebp - 8]
741a4307: push eax
741a4308: mov eax, dword ptr [ebp + 8]
741a430b: push eax
741a430c: call 0x741a456c
741a4311: jmp 0x741a4316
741a4316: pop edi
741a4317: pop esi
741a4318: pop ebx
741a4319: leave 
741a431a: ret 4

### SLOT 5
741a431d: push ebp
741a431e: mov ebp, esp
741a4320: push ebx
741a4321: push esi
741a4322: push edi
741a4323: cmp dword ptr [ebp + 8], 0
741a4327: jne 0x741a4334
741a432d: xor eax, eax
741a432f: jmp 0x741a4341
741a4334: mov ecx, dword ptr [ebp + 8]
741a4337: call 0x741a4740
741a433c: jmp 0x741a4341
741a4341: pop edi
741a4342: pop esi
741a4343: pop ebx
741a4344: leave 
741a4345: ret 4

### SLOT 15
741a4348: push ebp
741a4349: mov ebp, esp
741a434b: push ebx
741a434c: push esi
741a434d: push edi
741a434e: cmp dword ptr [ebp + 8], 0
741a4352: jne 0x741a435d
741a4358: jmp 0x741a4374
741a435d: mov eax, dword ptr [ebp + 0xc]
741a4360: push eax
741a4361: mov eax, dword ptr [ebp + 8]
741a4364: push eax
741a4365: mov ecx, 0x741c15c8
741a436a: call 0x741a9bc6
741a436f: jmp 0x741a4374
741a4374: pop edi
741a4375: pop esi
741a4376: pop ebx
741a4377: leave 
741a4378: ret 8

### SLOT 8
741a437b: push ebp
741a437c: mov ebp, esp
741a437e: push ebx
741a437f: push esi
741a4380: push edi
741a4381: cmp dword ptr [ebp + 8], 0
741a4385: jne 0x741a4390
741a438b: jmp 0x741a43a7
741a4390: mov eax, dword ptr [ebp + 0xc]
741a4393: push eax
741a4394: mov eax, dword ptr [ebp + 8]
741a4397: push eax
741a4398: mov ecx, 0x741c15c8
741a439d: call 0x741a4aa0
741a43a2: jmp 0x741a43a7
741a43a7: pop edi
741a43a8: pop esi
741a43a9: pop ebx
741a43aa: leave 
741a43ab: ret 8

### SLOT 14
741a43ae: push ebp
741a43af: mov ebp, esp
741a43b1: push ebx
741a43b2: push esi
741a43b3: push edi
741a43b4: cmp dword ptr [ebp + 8], 0
741a43b8: jne 0x741a43c3
741a43be: jmp 0x741a43da
741a43c3: mov eax, dword ptr [ebp + 0xc]
741a43c6: push eax
741a43c7: mov eax, dword ptr [ebp + 8]
741a43ca: push eax
741a43cb: mov ecx, 0x741c15c8
741a43d0: call 0x741a9c2a
741a43d5: jmp 0x741a43da
741a43da: pop edi
741a43db: pop esi
741a43dc: pop ebx
741a43dd: leave 
741a43de: ret 8

### SLOT 13
741a43e1: push ebp
741a43e2: mov ebp, esp
741a43e4: push ebx
741a43e5: push esi
741a43e6: push edi
741a43e7: cmp dword ptr [ebp + 8], 0
741a43eb: jne 0x741a43f6
741a43f1: jmp 0x741a4431
741a43f6: mov ecx, dword ptr [ebp + 8]
741a43f9: call 0x741a47f0
741a43fe: movzx eax, ax
741a4401: cmp eax, 0xffff
741a4406: je 0x741a441c
741a440c: mov eax, dword ptr [ebp + 0xc]
741a440f: push eax
741a4410: mov ecx, dword ptr [ebp + 8]
741a4413: call 0x741a4810
741a4418: mov word ptr [ebp + 0xc], ax
741a441c: mov eax, dword ptr [ebp + 0x10]
741a441f: push eax
741a4420: mov eax, dword ptr [ebp + 0xc]
741a4423: push eax
741a4424: mov ecx, dword ptr [ebp + 8]
741a4427: call 0x741a2bca
741a442c: jmp 0x741a4431
741a4431: pop edi
741a4432: pop esi
741a4433: pop ebx
741a4434: leave 
741a4435: ret 0xc

### SLOT 9
741a4438: push ebp
741a4439: mov ebp, esp
741a443b: push ebx
741a443c: push esi
741a443d: push edi
741a443e: cmp dword ptr [ebp + 8], 0
741a4442: je 0x741a445b
741a4448: mov ecx, dword ptr [ebp + 8]
741a444b: call 0x741a47b0
741a4450: movzx eax, ax
741a4453: test eax, eax
741a4455: jne 0x741a4462
741a445b: xor eax, eax
741a445d: jmp 0x741a446f
741a4462: mov ecx, dword ptr [ebp + 8]
741a4465: call 0x741a33c1
741a446a: jmp 0x741a446f
741a446f: pop edi
741a4470: pop esi
741a4471: pop ebx
741a4472: leave 
741a4473: ret 4

### SLOT 10
741a4476: push ebp
741a4477: mov ebp, esp
741a4479: push ebx
741a447a: push esi
741a447b: push edi
741a447c: cmp dword ptr [ebp + 8], 0
741a4480: je 0x741a4499
741a4486: mov ecx, dword ptr [ebp + 8]
741a4489: call 0x741a47b0
741a448e: movzx eax, ax
741a4491: test eax, eax
741a4493: jne 0x741a449e
741a4499: jmp 0x741a44af
741a449e: mov eax, dword ptr [ebp + 0xc]
741a44a1: push eax
741a44a2: mov ecx, dword ptr [ebp + 8]
741a44a5: call 0x741a31b1
741a44aa: jmp 0x741a44af
741a44af: pop edi
741a44b0: pop esi
741a44b1: pop ebx
741a44b2: leave 
741a44b3: ret 8

### SLOT 11
741a44b6: push ebp
741a44b7: mov ebp, esp
741a44b9: push ebx
741a44ba: push esi
741a44bb: push edi
741a44bc: cmp dword ptr [ebp + 8], 0
741a44c0: je 0x741a44d9
741a44c6: mov ecx, dword ptr [ebp + 8]
741a44c9: call 0x741a47b0
741a44ce: movzx eax, ax
741a44d1: test eax, eax
741a44d3: jne 0x741a44de
741a44d9: jmp 0x741a44ef
741a44de: mov eax, dword ptr [ebp + 0xc]
741a44e1: push eax
741a44e2: mov ecx, dword ptr [ebp + 8]
741a44e5: call 0x741a3145
741a44ea: jmp 0x741a44ef
741a44ef: pop edi
741a44f0: pop esi
741a44f1: pop ebx
741a44f2: leave 
741a44f3: ret 8

### SLOT 1
741a44f6: push ebp
741a44f7: mov ebp, esp
741a44f9: push ebx
741a44fa: push esi
741a44fb: push edi
741a44fc: cmp dword ptr [ebp + 8], 0
741a4500: jne 0x741a450b
741a4506: jmp 0x741a451c
741a450b: mov eax, dword ptr [ebp + 0xc]
741a450e: push eax
741a450f: mov ecx, dword ptr [ebp + 8]
741a4512: call 0x741a4710
741a4517: jmp 0x741a451c
741a451c: pop edi
741a451d: pop esi
741a451e: pop ebx
741a451f: leave 
741a4520: ret 8

### SLOT 2
741a4523: push ebp
741a4524: mov ebp, esp
741a4526: push ebx
741a4527: push esi
741a4528: push edi
741a4529: cmp dword ptr [ebp + 8], 0
741a452d: jne 0x741a4538
741a4533: jmp 0x741a4549
741a4538: mov eax, dword ptr [ebp + 0xc]
741a453b: push eax
741a453c: mov ecx, dword ptr [ebp + 8]
741a453f: call 0x741a4760
741a4544: jmp 0x741a4549
741a4549: pop edi
741a454a: pop esi
741a454b: pop ebx
741a454c: leave 
741a454d: ret 8

### SLOT 3
741a4550: push ebp
741a4551: mov ebp, esp
741a4553: push ebx
741a4554: push esi
741a4555: push edi
741a4556: mov eax, dword ptr [ebp + 8]
741a4559: push eax
741a455a: call dword ptr [0x741c45ec]   ; USER32.dll!GetCursorPos
741a4560: jmp 0x741a4565
741a4565: pop edi
741a4566: pop esi
741a4567: pop ebx
741a4568: leave 
741a4569: ret 4

### SLOT 16
741a456c: push ebp
741a456d: mov ebp, esp
741a456f: sub esp, 4
741a4572: push ebx
741a4573: push esi
741a4574: push edi
741a4575: cmp dword ptr [ebp + 8], 0
741a4579: jne 0x741a4584
741a457f: jmp 0x741a45a5
741a4584: mov ecx, dword ptr [ebp + 8]
741a4587: call 0x741a47d0
741a458c: mov word ptr [ebp - 4], ax
741a4590: mov eax, dword ptr [ebp + 0xc]
741a4593: push eax
741a4594: mov eax, dword ptr [ebp - 4]
741a4597: push eax
741a4598: mov ecx, dword ptr [ebp + 8]
741a459b: call 0x741a2bca
741a45a0: jmp 0x741a45a5
741a45a5: pop edi
741a45a6: pop esi
741a45a7: pop ebx
741a45a8: leave 
741a45a9: ret 8

### SLOT 19
741a45ac: push ebp
741a45ad: mov ebp, esp
741a45af: sub esp, 4
741a45b2: push ebx
741a45b3: push esi
741a45b4: push edi
741a45b5: mov ecx, 0x741c15c8
741a45ba: call 0x741a49e0
741a45bf: mov dword ptr [ebp - 4], eax
741a45c2: push 1
741a45c4: push 0
741a45c6: mov eax, dword ptr [ebp - 4]
741a45c9: push eax
741a45ca: call dword ptr [0x741c45e0]   ; USER32.dll!InvalidateRect
741a45d0: mov eax, dword ptr [ebp - 4]
741a45d3: push eax
741a45d4: call dword ptr [0x741c45f0]   ; USER32.dll!UpdateWindow
741a45da: jmp 0x741a45df
741a45df: pop edi
741a45e0: pop esi
741a45e1: pop ebx
741a45e2: leave 
741a45e3: ret 

### SLOT 20
741a45e4: push ebp
741a45e5: mov ebp, esp
741a45e7: push ebx
741a45e8: push esi
741a45e9: push edi
741a45ea: mov eax, dword ptr [ebp + 8]
741a45ed: push eax
741a45ee: mov ecx, dword ptr [0x741c1ba8]
741a45f4: call 0x741a5850
741a45f9: jmp 0x741a45fe
741a45fe: pop edi
741a45ff: pop esi
741a4600: pop ebx
741a4601: leave 
741a4602: ret 4

### SLOT 21
741a4605: push ebp
741a4606: mov ebp, esp
741a4608: push ebx
741a4609: push esi
741a460a: push edi
741a460b: mov eax, dword ptr [ebp + 0xc]
741a460e: push eax
741a460f: mov eax, dword ptr [ebp + 8]
741a4612: push eax
741a4613: mov ecx, 0x741c15c8
741a4618: call 0x741a48c0
741a461d: push eax
741a461e: mov ecx, dword ptr [0x741c1ba8]
741a4624: call 0x741a5b89
741a4629: jmp 0x741a462e
741a462e: pop edi
741a462f: pop esi
741a4630: pop ebx
741a4631: leave 
741a4632: ret 8
741a4635: int3 
741a4636: int3 
741a4637: int3 
741a4638: int3 
741a4639: int3 
741a463a: int3 
741a463b: int3 
741a463c: int3 
741a463d: int3 
741a463e: int3 
741a463f: int3 
