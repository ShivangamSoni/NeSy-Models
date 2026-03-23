% The neural annotated disjunction (nAD). 
% It connects the PyTorch network (mnist_net) to the logic.
% It maps an image X to a digit Y over the domain [0, 1, 2, 3, 4, 5, 6, 7, 8, 9].
nn(mnist_net, [X], Y, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]) :: digit(X, Y).

% The logical rule for addition.
% It uses the neural predicate to recognize the digits, then performs standard arithmetic.
addition(X, Y, Z) :- digit(X, X2), digit(Y, Y2), Z is X2 + Y2.
