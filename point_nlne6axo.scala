// 随机生成的坐标点文件
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 示例坐标点
val examplePoint = Point(3.5, 4.2)
println(examplePoint)
