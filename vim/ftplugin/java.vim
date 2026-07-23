" ==========================================
" MÓDULO AISLADO: JAVA (INTERACTIVO Y SENIOR)
" ==========================================

" --- Compilar y Ejecutar con F5 ---
nnoremap <buffer> <F5> :w <bar> !javac % && java %:r<CR>

" ==========================================
" 1. CONTROL DE FLUJO (Posicionamiento Modal)
" Aquí es más rápido que Vim te posicione dentro 
" de los caracteres en lugar de pedir prompts.
" ==========================================
inoremap <buffer> ,,sout System.out.println("");<Left><Left><Left>
inoremap <buffer> ,,if if () {<CR>}<Esc>O<Up><End><Left><Left><Left>
inoremap <buffer> ,,ifelse if () {<CR>}<CR>else {<CR>}<Esc>3k$2hi
inoremap <buffer> ,,while while () {<CR>}<Esc>k$2hi
inoremap <buffer> ,,dowhile do {<CR>} while ();<Esc>kO
inoremap <buffer> ,,for for (int i = 0; i < ; i++) {<CR>}<Esc>k$7hi

" ==========================================
" 2. ENCAPSULAMIENTO ESTRICTO
" Pide el nombre de la variable por prompt abajo
" ==========================================
inoremap <buffer> ,,int private int <C-r>=input('Nombre de la variable int: ')<CR>;
inoremap <buffer> ,,String private String <C-r>=input('Nombre de la variable String: ')<CR>;
inoremap <buffer> ,,float private float <C-r>=input('Nombre de la variable float: ')<CR>;
inoremap <buffer> ,,double private double <C-r>=input('Nombre de la variable double: ')<CR>;

" ==========================================
" 3. ARQUITECTURA INTERACTIVA DE CLASES
" Se detiene, pide el nombre y lo inyecta solo
" ==========================================

" Baseclass: Pide el nombre, crea el bloque y te deja adentro listo para codificar
inoremap <buffer> ,,baseclass public class <C-r>=input('Nombre de la clase: ')<CR> {<CR>}<Esc>O

" Basemain: Pide el nombre, crea clase + main, y te mete directo al cuerpo del main
inoremap <buffer> ,,basemain public class <C-r>=input('Nombre de la clase con main: ')<CR> {<CR>public static void main(String[] args) {<CR>}<CR>}<Esc>2kO

" Constructor: Pide el nombre de la clase y te deja dentro de sus llaves
inoremap <buffer> ,,cons public <C-r>=input('Nombre de la clase para el constructor: ')<CR>() {<CR>}<Esc>O

" Getters interactivas: Pide tipo y nombre de propiedad; te deja listo en el return
inoremap <buffer> ,,get public <C-r>=input('Tipo de dato devuelto: ')<CR> get<C-r>=input('Nombre del metodo (Ej. Nombre): ')<CR>() {<CR>return ;<CR>}<Esc>k$i

" Setters interactivas: Pide tipo y propiedad; te arma la asignación 'this.x = x' sola
inoremap <buffer> ,,set public void set<C-r>=input('Nombre del metodo (Ej. Nombre): ')<CR>(<C-r>=input('Tipo de dato: ')<CR> property) {<CR>this.property = property;<CR>}<Esc>k$Fpciw
