@Entry
@Component
struct Index {
  @State message: string = 'Hello 彭宗';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .onClick(() => {
          this.message = 'Welcome';
        })
        
      Button('2023030203021')
        .id('HarmonyOSButton')
        .backgroundColor('#007DFF')
        .fontColor('#FFFFFF')
        .fontSize(30)
        .fontWeight(FontWeight.Medium)
        .width(300)
        .height(80)
        .borderRadius(20)
        .alignRules({
          top: { anchor: 'HelloWorld', align: VerticalAlign.Bottom },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .margin({ top: 40 })
        .onClick(() => {
          // 按钮点击事件处理
          console.info('鸿蒙按钮被点击了');
        })
    }
    .height('100%')
    .width('100%')
  }
}