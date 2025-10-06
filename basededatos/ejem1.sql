CREATE DATABASE IF NOT EXISTS `basededatos` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
use `basededatos`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
INSERT INTO `usuarios` (`nombre`, `email`) VALUES
('Javier Medina', 'WERWR@SDFSF'),
('Juan Perez', 'ASDASD@SDFSDF'),
('Maria Lopez', 'ZXZXZ@XZXZX');
INSERT INTO `usuarios` (`nombre`, `email`) VALUES
('Ana Gomez', 'QWQWQ@QWQWQ'),
('Luis Torres', 'PLPLPL@PLPLPL'),
('Sofia Ruiz', 'MNMNMN@MNMNMN');
INSERT INTO `usuarios` (`nombre`, `email`) VALUES
('Carlos Sanchez', 'TYTYTY@TYTYTY'),
('Laura Fernandez', 'GHGHGH@GHGHGH'),
('Diego Ramirez', 'JKJKJK@JKJKJK'); 

