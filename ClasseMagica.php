<?php

class Pessoa {
    private $dados = array();
    
    public function __set($nome, $valor) {
        echo "Chamando método __set para definir $nome com valor $valor\n";
        $this->dados[$nome] = $valor;
    }
    
    public function __get($nome) {
        echo "Chamando método __get para obter o valor de $nome\n";
        if (isset($this->dados[$nome])) {
            return $this->dados[$nome];
        } else {
            return "Propriedade '$nome' não definida\n";
        }
    }
    
    public function __isset($nome) {
        echo "Chamando método __isset para verificar se $nome está definido\n";
        return isset($this->dados[$nome]);
    }
    
    public function __unset($nome) {
        echo "Chamando método __unset para remover $nome\n";
        unset($this->dados[$nome]);
    }
    
    public function __toString() {
        return "Objeto Pessoa com os seguintes dados: " . print_r($this->dados, true);
    }
    
    public function __sleep() {
        echo "Serializando objeto Pessoa\n";
        return array('dados');
    }
    
    public function __wakeup() {
        echo "Deserializando objeto Pessoa\n";
    }
    
    public function __clone() {
        echo "Clonando objeto Pessoa\n";
        $this->dados = unserialize(serialize($this->dados));
    }
}

// Exemplo de uso da classe
$pessoa = new Pessoa();

// Testando __set
$pessoa->nome = "João";
$pessoa->idade = 30;

// Testando __get
echo $pessoa->nome . "\n";
echo $pessoa->idade . "\n";

// Testando __isset
var_dump(isset($pessoa->nome));
var_dump(isset($pessoa->altura));

// Testando __toString
echo $pessoa . "\n";

// Testando __unset
unset($pessoa->idade);
var_dump(isset($pessoa->idade));

// Testando clone
$pessoa2 = clone $pessoa;