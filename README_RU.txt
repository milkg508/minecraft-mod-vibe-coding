BILAL KATANA — Fabric 1.21.1

Что делает:
- Добавляет предмет "Катана".
- Основной удар: 10 урона при полностью заряженной атаке.
- Сплеш: 10 урона всем живым существам в радиусе 2.5 блока вокруг основной цели.
- Крафт вертикальный:
      [ЖЕЛЕЗНЫЙ БЛОК]
      [ЖЕЛЕЗНЫЙ БЛОК]
      [ПАЛКА]
- Текстура: assets/bilalcraft/textures/item/katana.png, ровно 16x16.

Важно:
Это исходный Fabric-проект. В текущей рабочей среде невозможно загрузить Minecraft/Fabric
зависимости и честно собрать рабочий remapped .jar, поэтому фальшивый .jar сюда не положен.

Для игры нужны:
1. Minecraft Java Edition 1.21.1
2. Fabric Loader для 1.21.1
3. Fabric API для 1.21.1
4. Собранный bilal-katana-1.0.0.jar

Сборка:
- Открыть проект в IntelliJ IDEA как Gradle project ИЛИ собрать через Gradle/Gradle Wrapper.
- Команда: gradle build
- Результат: build/libs/bilal-katana-1.0.0.jar
- Его положить в .minecraft/mods вместе с Fabric API.

Команда для получения катаны:
/give @s bilalcraft:katana
