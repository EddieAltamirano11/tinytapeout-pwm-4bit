import cocotb
from cocotb.triggers import Timer


@cocotb.test()
async def comprobar_pwm(dut):
    dut.ena.value = 1
    dut.uio_in.value = 0
    dut.ui_in.value = 0
    dut.clk.value = 0
    dut.rst_n.value = 0
    await Timer(31_250, unit="ns")
    dut.clk.value = 1
    await Timer(31_250, unit="ns")
    dut.clk.value = 0
    dut.rst_n.value = 1

    for duty in range(16):
        dut.ui_in.value = duty
        for fase in range(16):
            await Timer(31_250, unit="ns")
            esperado = 0x81 if fase < duty else 0
            assert int(dut.uo_out.value) == esperado, (duty, fase)
            assert int(dut.uio_oe.value) == 0
            dut.clk.value = 1
            await Timer(31_250, unit="ns")
            dut.clk.value = 0
