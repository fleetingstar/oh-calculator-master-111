@Entry
@Component
struct Calculator {
  // 状态变量：显示文本、当前输入值、上一次值、运算符
  @State displayText: string = "0";
  @State currentValue: number = 0;
  @State lastValue: number = 0;
  @State operator: string = "";
  @State isNewInput: boolean = true; // 是否为新输入（点击运算符后需清空显示）

  build() {
    Column() {
      //  显示区域
      Stack() {
        Text(this.displayText)
          .fontSize(48)
          .fontWeight(FontWeight.Bold)
          .textAlign(TextAlign.End)
          .padding(20)
          .layoutWeight(1)
      }
      .backgroundColor("#f5f5f5")
      .width('100%')
      .height(200)

      // 按键区域
      Grid() {
        // 第一行：AC、清空、%、÷
        GridItem() { Button("AC").onClick(() => this.clearAll()) }
        GridItem() { Button("←").onClick(() => this.deleteLast()) }
        GridItem() { Button("%").onClick(() => this.setOperator("%")) }
        GridItem() { Button("÷").onClick(() => this.setOperator("÷")) }

        // 第二行：7、8、9、×
        GridItem() { Button("7").onClick(() => this.appendNumber(7)) }
        GridItem() { Button("8").onClick(() => this.appendNumber(8)) }
        GridItem() { Button("9").onClick(() => this.appendNumber(9)) }
        GridItem() { Button("×").onClick(() => this.setOperator("×")) }

        // 第三行：4、5、6、-
        GridItem() { Button("4").onClick(() => this.appendNumber(4)) }
        GridItem() { Button("5").onClick(() => this.appendNumber(5)) }
        GridItem() { Button("6").onClick(() => this.appendNumber(6)) }
        GridItem() { Button("-").onClick(() => this.setOperator("-")) }

        // 第四行：1、2、3、+
        GridItem() { Button("1").onClick(() => this.appendNumber(1)) }
        GridItem() { Button("2").onClick(() => this.appendNumber(2)) }
        GridItem() { Button("3").onClick(() => this.appendNumber(3)) }
        GridItem() { Button("+").onClick(() => this.setOperator("+")) }

        // 第五行：0、.、=
        GridItem() { Button("0").onClick(() => this.appendNumber(0)) }//.gridSpan(2)
        GridItem() { Button(".").onClick(() => this.appendDot()) }
        GridItem() { Button("=").onClick(() => this.calculateResult()) }
      }
      .columnsTemplate("1fr 1fr 1fr 1fr") // 4列等宽
      .rowsGap(10)
      .columnsGap(10)
      .padding(10)
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
  }

  // 清空所有状态
  clearAll() {
    this.displayText = "0";
    this.currentValue = 0;
    this.lastValue = 0;
    this.operator = "";
    this.isNewInput = true;
  }

  // 删除最后一位数字
  deleteLast() {
    if (this.displayText.length === 1) {
      this.displayText = "0";
    } else {
      this.displayText = this.displayText.substring(0, this.displayText.length - 1);
    }
    this.currentValue = parseFloat(this.displayText);
  }

  // 拼接数字
  appendNumber(num: number) {
    if (this.isNewInput) {
      this.displayText = num.toString();
      this.isNewInput = false;
    } else {
      this.displayText += num.toString();
    }
    this.currentValue = parseFloat(this.displayText);
  }

  // 拼接小数点
  appendDot() {
    if (!this.displayText.includes(".")) {
      this.displayText += ".";
      this.currentValue = parseFloat(this.displayText);
    }
  }

  // 设置运算符
  setOperator(op: string) {
    this.lastValue = this.currentValue; // 保存上一次输入的值
    this.operator = op;
    this.isNewInput = true; // 点击运算符后，下一次输入为新数字
  }

  // 计算结果
  calculateResult() {
    let result = 0;
    switch (this.operator) {
      case "+":
        result = this.lastValue + this.currentValue;
        break;
      case "-":
        result = this.lastValue - this.currentValue;
        break;
      case "×":
        result = this.lastValue * this.currentValue;
        break;
      case "÷":
        // 处理除数为0的情况
        result = this.currentValue === 0 ? 0 : this.lastValue / this.currentValue;
        break;
      case "%":
        result = this.lastValue % this.currentValue;
        break;
      default:
        result = this.currentValue;
    }
    // 处理小数位数（保留6位，避免超长小数）
    this.displayText = result.toString().replace(/\.0+$/, "") || "0";
    this.currentValue = result;
    this.isNewInput = true; // 计算后，下一次输入为新数字
  }
}