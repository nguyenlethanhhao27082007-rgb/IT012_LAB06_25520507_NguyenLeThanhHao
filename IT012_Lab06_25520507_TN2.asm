# Ho va ten: Nguyen Le Thanh Hao
# MSSV: 25520507
# Ma nguon 2 -- gio co chi so AQI cao nhat

.data
aqi:  .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
      .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
m1:   .asciiz "Cao nhat: "
m2:   .asciiz " luc "
m3:   .asciiz " gio\n"

.text
.globl main
main:
  # lan goi 1: ca ngay
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  # >>> lan goi 2: 8 gio dau ngay (gio 0 den gio 7)
  la   $a0, aqi
  li   $a1, 8
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  # >>> lan goi 3: 12 gio cuoi ngay, bat dau tu aqi[12]
  la   $a0, aqi
  addi $a0, $a0, 48       # 12 * 4 = 48 byte
  li   $a1, 12
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  li   $v0, 10
  syscall

# max_hour
# Tham so: $a0 = dia chi mang, $a1 = so phan tu (>= 1)
# Tra ve:  $v0 = gia tri lon nhat, $v1 = chi so nho nhat cua no
# Thanh ghi su dung: $t0 (i), $t1 (dia chi a[i]), $t2 (gia tri a[i]), $t3 (co so sanh)
max_hour:
  lw   $v0, 0($a0)        # max = a[0]
  li   $v1, 0             # max_idx = 0
  li   $t0, 1             # i = 1
mh_loop:
  beq  $t0, $a1, mh_done  # neu i == n thi thoat
  sll  $t1, $t0, 2        # do doi 4 * i
  add  $t1, $a0, $t1      # dia chi &a[i]
  lw   $t2, 0($t1)        # $t2 = a[i]
  slt  $t3, $v0, $t2      # $t3 = 1 neu max < a[i] (lon hon han)
  beq  $t3, $zero, mh_next
  add  $v0, $t2, $zero    # cap nhat max
  add  $v1, $t0, $zero    # cap nhat max_idx
mh_next:
  addi $t0, $t0, 1        # i++
  j    mh_loop
mh_done:
  jr   $ra

# print_max (cho san): $a0 = chi so AQI, $a1 = gio
print_max:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  jr   $ra