
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% EXAMPLES OF CALLS to BlockCipherDecrypt 

% From task description:
plain = BlockCipherDecrypt('tq;N1rl,wfm','KEKW')
% From grader, "Code to call your function"

plain = BlockCipherDecrypt('!OZQEiK[AXEk:SZQRcSaR_T','Rick')

% More from grader (some of the tests)
plain = BlockCipherDecrypt('jx%2','131')
plain = BlockCipherDecrypt('zoboaWM_','A longish key')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% EXAMPLES OF CALLS to DecryptStringArray

% create a simple example by reusing the text from the BlockCipherDecrypt
% function
sArray = ["tq;N1rl,wfm" ; "tq;N1rl,wfm"] % 2x1 string array (repeated message)
plainText = DecryptStringArray(sArray,'KEKW') % expect 2x1 string array output

% From grader, "Code to call your function"
sArray = [ "j#'1&!t~" ; "&{v1$r$(+" ] % 2x1 string array
plainText = DecryptStringArray(sArray,'131') % expect 2x1 string array output

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% EXAMPLE OF CALL to WriteDecryptedFile

% From grader, "Code to call your function"
WriteDecryptedFile('output.txt',["tq;N1rl,wfm"; "y'4Wm8A@KhKG:E@G<F"],["ILoveMATLAB"; "Nah Bruh C on top!"]);
readlines('output.txt') % should produce a 5x1 string array