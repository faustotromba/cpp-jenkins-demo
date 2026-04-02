import subprocess
import unittest

class TestHelloWorld(unittest.TestCase):

    def setUp(self):
        # Esegue il programma e cattura l'output
        result = subprocess.run(['./hello_world'], capture_output=True, text=True)
        self.output = result.stdout

    def test_output_contiene_hello(self):
        self.assertIn("Hello from Jenkins + Docker!", self.output)

    def test_risultato_somma(self):
        self.assertIn("42", self.output)

    def test_exit_code(self):
        result = subprocess.run(['./hello_world'], capture_output=True)
        self.assertEqual(result.returncode, 0)

if __name__ == '__main__':
    unittest.main(verbosity=2)