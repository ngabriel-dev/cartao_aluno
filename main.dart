
void main() {

  String aluno = "Nickolas Gabriel";
  String curso = "Computação Móvel";

  List<String> interesses = [
    "Flutter",
    "Banco de Dados",
    "Java",
    "Jogos"
  ];

  print(aluno);
  print(curso);

  for (var interesse in interesses) {
    print(interesse);
  }

}void main() {

  int participacoes = 4;

  if (participacoes == 0) {
    print("Clique para participar");
  } else if (participacoes < 3) {
    print("Continue praticando");
  } else {
    print("Excelente participação");
  }

}git clone https://github.com/flutter/flutter.git ~/flutter