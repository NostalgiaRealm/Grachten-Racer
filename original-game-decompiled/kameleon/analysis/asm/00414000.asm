; void SetGameStrings()
=== B 414000 (A 0x413530 ('void SetGameStrings()', 'game/gamestrings.cpp', 'FUNCTION'))
         414000  push 'OK'
         414005  push 0
         414007  mov ecx, <CStringTable g_stringTable; // name guessed>
         41400c  call <void CStringTable::SetString>
         414011  push 'Annuleren'
         414016  push 1
         414018  mov ecx, <CStringTable g_stringTable; // name guessed>
         41401d  call <void CStringTable::SetString>
         414022  push 'Ja'
         414027  push 2
         414029  mov ecx, <CStringTable g_stringTable; // name guessed>
         41402e  call <void CStringTable::SetString>
         414033  push 'Nee'
         414038  push 3
         41403a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41403f  call <void CStringTable::SetString>
         414044  push 'Weergave'
         414049  push 0x64
         41404b  mov ecx, <CStringTable g_stringTable; // name guessed>
         414050  call <void CStringTable::SetString>
         414055  push 'Selecteer stuurprogramma:'
         41405a  push 0x65
         41405c  mov ecx, <CStringTable g_stringTable; // name guessed>
         414061  call <void CStringTable::SetString>
         414066  push 'Selecteer onderdeel:'
         41406b  push 0x66
         41406d  mov ecx, <CStringTable g_stringTable; // name guessed>
         414072  call <void CStringTable::SetString>
         414077  push 'Selecteer kleur diepte:'
         41407c  push 0x67
         41407e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414083  call <void CStringTable::SetString>
         414088  push 'Selecteer resolutie:'
         41408d  push 0x68
         41408f  mov ecx, <CStringTable g_stringTable; // name guessed>
         414094  call <void CStringTable::SetString>
         414099  push 'Draai in een venster'
         41409e  push 0x69
         4140a0  mov ecx, <CStringTable g_stringTable; // name guessed>
         4140a5  call <void CStringTable::SetString>
         4140aa  push 'DirectX 7'
         4140af  push 0x6a
         4140b1  mov ecx, <CStringTable g_stringTable; // name guessed>
         4140b6  call <void CStringTable::SetString>
         4140bb  push 'OpenGL'
         4140c0  push 0x6b
         4140c2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4140c7  call <void CStringTable::SetString>
         4140cc  push 'Software mode'
         4140d1  push 0x6c
         4140d3  mov ecx, <CStringTable g_stringTable; // name guessed>
         4140d8  call <void CStringTable::SetString>
         4140dd  push 'GDI'
         4140e2  push 0x6d
         4140e4  mov ecx, <CStringTable g_stringTable; // name guessed>
         4140e9  call <void CStringTable::SetString>
         4140ee  push 'Software mode'
         4140f3  push 0x6e
         4140f5  mov ecx, <CStringTable g_stringTable; // name guessed>
         4140fa  call <void CStringTable::SetString>
         4140ff  push 'Algemeen OpenGL'
         414104  push 0x6f
         414106  mov ecx, <CStringTable g_stringTable; // name guessed>
         41410b  call <void CStringTable::SetString>
         414110  push '3dfx OpenGL (Voodoo 1 en 2)'
         414115  push 0x70
         414117  mov ecx, <CStringTable g_stringTable; // name guessed>
         41411c  call <void CStringTable::SetString>
         414121  push '256 Colors'
         414126  push 0x71
         414128  mov ecx, <CStringTable g_stringTable; // name guessed>
         41412d  call <void CStringTable::SetString>
         414132  push 'Hoge kleuren (15 bit)'
         414137  push 0x72
         414139  mov ecx, <CStringTable g_stringTable; // name guessed>
         41413e  call <void CStringTable::SetString>
         414143  push 'Hoge kleuren (16 bit)'
         414148  push 0x73
         41414a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41414f  call <void CStringTable::SetString>
         414154  push 'Ware kleuren (24 bit)'
         414159  push 0x74
         41415b  mov ecx, <CStringTable g_stringTable; // name guessed>
         414160  call <void CStringTable::SetString>
         414165  push 'Ware kleuren (32 bit)'
         41416a  push 0x75
         41416c  mov ecx, <CStringTable g_stringTable; // name guessed>
         414171  call <void CStringTable::SetString>
         414176  push '%d bits kleur'
         41417b  push 0x76
         41417d  mov ecx, <CStringTable g_stringTable; // name guessed>
         414182  call <void CStringTable::SetString>
         414187  push '%d bij %d pixels'
         41418c  push 0x77
         41418e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414193  call <void CStringTable::SetString>
         414198  push 'Geluid'
         41419d  push 0xc8
         4141a2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4141a7  call <void CStringTable::SetString>
         4141ac  push 'Selecteer stuurprogramma:'
         4141b1  push 0xc9
         4141b6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4141bb  call <void CStringTable::SetString>
         4141c0  push 'Aantal stemmen dat tegelijk speelt (minder is sneller):'
         4141c5  push 0xca
         4141ca  mov ecx, <CStringTable g_stringTable; // name guessed>
         4141cf  call <void CStringTable::SetString>
         4141d4  push 'Muziek volume:'
         4141d9  push 0xcb
         4141de  mov ecx, <CStringTable g_stringTable; // name guessed>
         4141e3  call <void CStringTable::SetString>
         4141e8  push 'Geluidseffecten volume:'
         4141ed  push 0xcc
         4141f2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4141f7  call <void CStringTable::SetString>
         4141fc  push 'Geen geluid'
         414201  push 0xcd
         414206  mov ecx, <CStringTable g_stringTable; // name guessed>
         41420b  call <void CStringTable::SetString>
         414210  push '3D geluid'
         414215  push 0xce
         41421a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41421f  call <void CStringTable::SetString>
         414224  push '%d procent'
         414229  push 0xcf
         41422e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414233  call <void CStringTable::SetString>
         414238  push '%d stemmen'
         41423d  push 0xd0
         414242  mov ecx, <CStringTable g_stringTable; // name guessed>
         414247  call <void CStringTable::SetString>
         41424c  push 'Mijn'
         414251  push 0x2710
         414256  mov ecx, <CStringTable g_stringTable; // name guessed>
         41425b  call <void CStringTable::SetString>
         414260  push 'Springveer'
         414265  push 0x2711
         41426a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41426f  call <void CStringTable::SetString>
         414274  push 'Torpedo'
         414279  push 0x2712
         41427e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414283  call <void CStringTable::SetString>
         414288  push 'Raket'
         41428d  push 0x2713
         414292  mov ecx, <CStringTable g_stringTable; // name guessed>
         414297  call <void CStringTable::SetString>
         41429c  push 'Turbo'
         4142a1  push 0x2714
         4142a6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4142ab  call <void CStringTable::SetString>
         4142b0  push 'Druk op Enter om door te gaan'
         4142b5  push 0x2715
         4142ba  mov ecx, <CStringTable g_stringTable; // name guessed>
         4142bf  call <void CStringTable::SetString>
         4142c4  push 'Wil je de race beëindigen?'
         4142c9  push 0x2716
         4142ce  mov ecx, <CStringTable g_stringTable; // name guessed>
         4142d3  call <void CStringTable::SetString>
         4142d8  push "Spel gepauzeerd. Druk op 'P' om verder te gaan."
         4142dd  push 0x2717
         4142e2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4142e7  call <void CStringTable::SetString>
         4142ec  push 'Etappe'
         4142f1  push 0x2718
         4142f6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4142fb  call <void CStringTable::SetString>
         414300  push 'Ronde'
         414305  push 0x2719
         41430a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41430f  call <void CStringTable::SetString>
         414314  push 'Rnd'
         414319  push 0x271a
         41431e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414323  call <void CStringTable::SetString>
         414328  push 'Pos'
         41432d  push 0x271b
         414332  mov ecx, <CStringTable g_stringTable; // name guessed>
         414337  call <void CStringTable::SetString>
         41433c  push 'Besturing met het toetsenbord'
         414341  push 0x271c
         414346  mov ecx, <CStringTable g_stringTable; // name guessed>
         41434b  call <void CStringTable::SetString>
         414350  push 'Pijl omhoog#Gas geven'
         414355  push 0x271d
         41435a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41435f  call <void CStringTable::SetString>
         414364  push 'Pijl omlaag#Remmen'
         414369  push 0x271e
         41436e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414373  call <void CStringTable::SetString>
         414378  push 'Pijl links/rechts#Sturen'
         41437d  push 0x271f
         414382  mov ecx, <CStringTable g_stringTable; // name guessed>
         414387  call <void CStringTable::SetString>
         41438c  push 'Ctrl#Gebruik bonus'
         414391  push 0x2720
         414396  mov ecx, <CStringTable g_stringTable; // name guessed>
         41439b  call <void CStringTable::SetString>
         4143a0  push 'Enter#Gooi bonus weg'
         4143a5  push 0x2721
         4143aa  mov ecx, <CStringTable g_stringTable; // name guessed>
         4143af  call <void CStringTable::SetString>
         4143b4  push '1/2/3/4#Verander camerapositie'
         4143b9  push 0x2722
         4143be  mov ecx, <CStringTable g_stringTable; // name guessed>
         4143c3  call <void CStringTable::SetString>
         4143c8  push 'Shift#Kijk naar achteren'
         4143cd  push 0x2723
         4143d2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4143d7  call <void CStringTable::SetString>
         4143dc  push 'P#Pauzeer spel'
         4143e1  push 0x2724
         4143e6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4143eb  call <void CStringTable::SetString>
         4143f0  push 'Kampioenschap'
         4143f5  push 0x2725
         4143fa  mov ecx, <CStringTable g_stringTable; // name guessed>
         4143ff  call <void CStringTable::SetString>
         414404  push 'In dit menu kun je een kampioenschap selecteren.#De namen van kampioenschappen die niet zijn#ingekleurd, kun je nog nie
         414409  push 0x2726
         41440e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414413  call <void CStringTable::SetString>
         414418  push 'Quick race'
         41441d  push 0x2727
         414422  mov ecx, <CStringTable g_stringTable; // name guessed>
         414427  call <void CStringTable::SetString>
         41442c  push 'In dit menu kun je een etappe selecteren die je wilt#gaan racen.##Je kiest in welk deel van de stad je wilt racen. De#e
         414431  push 0x2728
         414436  mov ecx, <CStringTable g_stringTable; // name guessed>
         41443b  call <void CStringTable::SetString>
         414440  push 'Karakter en boot'
         414445  push 0x2729
         41444a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41444f  call <void CStringTable::SetString>
         414454  push 'In dit menu selecteer je het karakter en de#boot waarmee je wilt racen. De namen van de#karakters en boten die niet zij
         414459  push 0x272a
         41445e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414463  call <void CStringTable::SetString>
         414468  push 'Welkom bij de Schippers Van De Kameleon!'
         41446d  push 0x272b
         414472  mov ecx, <CStringTable g_stringTable; // name guessed>
         414477  call <void CStringTable::SetString>
         41447c  push 'Je bent nu in het hoofdmenu. Je kunt door het menu#bladeren met de pijltjestoetsen. Gebruik Enter om#een keuze te maken
         414481  push 0x272c
         414486  mov ecx, <CStringTable g_stringTable; // name guessed>
         41448b  call <void CStringTable::SetString>
         414490  push 'Etappe'
         414495  push 0x272d
         41449a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41449f  call <void CStringTable::SetString>
         4144a4  push 'In dit menu kun je één van de etappes van het#kampioenschap selecteren.'
         4144a9  push 0x272e
         4144ae  mov ecx, <CStringTable g_stringTable; // name guessed>
         4144b3  call <void CStringTable::SetString>
         4144b8  push 'Stad'
         4144bd  push 0x272f
         4144c2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4144c7  call <void CStringTable::SetString>
         4144cc  push 'In het onderdeel Sightseeing kun je vrij#rondvaren door de steden zonder tegenstanders.#Zo kun je alvast wennen aan de
         4144d1  push 0x2730
         4144d6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4144db  call <void CStringTable::SetString>
         4144e0  push 'Sightseeing'
         4144e5  push 0x2731
         4144ea  mov ecx, <CStringTable g_stringTable; // name guessed>
         4144ef  call <void CStringTable::SetString>
         4144f4  push 'Je bent nu bij Sightseeing. Hier kom je geen#tegenstanders tegen. Je kunt op je gemak de#stad verkennen en genieten van
         4144f9  push 0x2732
         4144fe  mov ecx, <CStringTable g_stringTable; // name guessed>
         414503  call <void CStringTable::SetString>
         414508  push 'Quick race'
         41450d  push 0x2733
         414512  mov ecx, <CStringTable g_stringTable; // name guessed>
         414517  call <void CStringTable::SetString>
         41451c  push 'Je bent nu in de Quick race. In de Quick race strijd#je in een etappe tegen andere racers.##Besturing met het toetsenbo
         414521  push 0x2734
         414526  mov ecx, <CStringTable g_stringTable; // name guessed>
         41452b  call <void CStringTable::SetString>
         414530  push 'Kampioenschap'
         414535  push 0x2735
         41453a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41453f  call <void CStringTable::SetString>
         414544  push 'Je bent nu in het Kampioenschap. Het Kampioenschap#bestaat uit vier delen, elk deel bestaat uit een#aantal etappes. In
         414549  push 0x2736
         41454e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414553  call <void CStringTable::SetString>
         414558  push 'Podium'
         41455d  push 0x2737
         414562  mov ecx, <CStringTable g_stringTable; // name guessed>
         414567  call <void CStringTable::SetString>
         41456c  push 'In dit scherm zie je de winnaars van het#kampioenschap. Als je als eerste geeindigd bent#dan krijg je toegang tot ander
         414571  push 0x2738
         414576  mov ecx, <CStringTable g_stringTable; // name guessed>
         41457b  call <void CStringTable::SetString>
         414580  push 'Opties'
         414585  push 0x2739
         41458a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41458f  call <void CStringTable::SetString>
         414594  push 'In dit menu kun je een aantal opties kiezen.##Als je voor de optie "Geavanceerde instellingen" kiest#zal Powerboat Race
         414599  push 0x273a
         41459e  mov ecx, <CStringTable g_stringTable; // name guessed>
         4145a3  call <void CStringTable::SetString>
         4145a8  push 'Speler'
         4145ad  push 0x273b
         4145b2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4145b7  call <void CStringTable::SetString>
         4145bc  push 'In dit scherm kun je één van de bestaande#spelernamen kiezen, of je kiest voor#"Nieuwe speler", waarna je je naam kunt
         4145c1  push 0x273c
         4145c6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4145cb  call <void CStringTable::SetString>
         4145d0  push 'Moeilijkheid'
         4145d5  push 0x273d
         4145da  mov ecx, <CStringTable g_stringTable; // name guessed>
         4145df  call <void CStringTable::SetString>
         4145e4  push 'De moeilijkheid bepaalt hoe snel de tegenstanders#varen.'
         4145e9  push 0x273e
         4145ee  mov ecx, <CStringTable g_stringTable; // name guessed>
         4145f3  call <void CStringTable::SetString>
         4145f8  push 'Besturing'
         4145fd  push 0x273f
         414602  mov ecx, <CStringTable g_stringTable; // name guessed>
         414607  call <void CStringTable::SetString>
         41460c  push 'In dit menu kun je kiezen of je met het#toetsenbord of met een joystick wilt spelen.#Als de optie voor de joystick zwar
         414611  push 0x2740
         414616  mov ecx, <CStringTable g_stringTable; // name guessed>
         41461b  call <void CStringTable::SetString>
         414620  push 'Volume'
         414625  push 0x2741
         41462a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41462f  call <void CStringTable::SetString>
         414634  push 'Bij deze instellingen kun je het volume instellen#van de muziek en van de effecten in het spel, zoals#het geluid van de
         414639  push 0x2742
         41463e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414643  call <void CStringTable::SetString>
         414648  push 'Je hebt een turbo opgepakt.'
         41464d  push 0x2743
         414652  mov ecx, <CStringTable g_stringTable; // name guessed>
         414657  call <void CStringTable::SetString>
         41465c  push "Je hebt torpedo's opgepakt."
         414661  push 0x2744
         414666  mov ecx, <CStringTable g_stringTable; // name guessed>
         41466b  call <void CStringTable::SetString>
         414670  push 'Je hebt doelzoekende raketten opgepakt.'
         414675  push 0x2745
         41467a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41467f  call <void CStringTable::SetString>
         414684  push 'Je hebt een melkbus opgepakt.'
         414689  push 0x2746
         41468e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414693  call <void CStringTable::SetString>
         414698  push 'Je hebt een springer opgepakt.'
         41469d  push 0x2747
         4146a2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4146a7  call <void CStringTable::SetString>
         4146ac  push 'Hoofdmenu'
         4146b1  push 0x2748
         4146b6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4146bb  call <void CStringTable::SetString>
         4146c0  push 'Kampioenschap'
         4146c5  push 0x2749
         4146ca  mov ecx, <CStringTable g_stringTable; // name guessed>
         4146cf  call <void CStringTable::SetString>
         4146d4  push 'Quickrace'
         4146d9  push 0x274a
         4146de  mov ecx, <CStringTable g_stringTable; // name guessed>
         4146e3  call <void CStringTable::SetString>
         4146e8  push 'Rondneuzen'
         4146ed  push 0x274b
         4146f2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4146f7  call <void CStringTable::SetString>
         4146fc  push 'Ranglijst'
         414701  push 0x274c
         414706  mov ecx, <CStringTable g_stringTable; // name guessed>
         41470b  call <void CStringTable::SetString>
         414710  push 'Credits'
         414715  push 0x274d
         41471a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41471f  call <void CStringTable::SetString>
         414724  push 'Instellingen'
         414729  push 0x274e
         41472e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414733  call <void CStringTable::SetString>
         414738  push 'Afsluiten'
         41473d  push 0x274f
         414742  mov ecx, <CStringTable g_stringTable; // name guessed>
         414747  call <void CStringTable::SetString>
         41474c  push 'Afsluiten?'
         414751  push 0x2750
         414756  mov ecx, <CStringTable g_stringTable; // name guessed>
         41475b  call <void CStringTable::SetString>
         414760  push 'Kies een kampioenschap'
         414765  push 0x2751
         41476a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41476f  call <void CStringTable::SetString>
         414774  push 'Kies een kampioenschap'
         414779  push 0x2752
         41477e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414783  call <void CStringTable::SetString>
         414788  push 'Kies een startpositie'
         41478d  push 0x2753
         414792  mov ecx, <CStringTable g_stringTable; // name guessed>
         414797  call <void CStringTable::SetString>
         41479c  push 'Kies een karakter'
         4147a1  push 0x2754
         4147a6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4147ab  call <void CStringTable::SetString>
         4147b0  push 'Snelheid'
         4147b5  push 0x2755
         4147ba  mov ecx, <CStringTable g_stringTable; // name guessed>
         4147bf  call <void CStringTable::SetString>
         4147c4  push 'Acceleratie'
         4147c9  push 0x2756
         4147ce  mov ecx, <CStringTable g_stringTable; // name guessed>
         4147d3  call <void CStringTable::SetString>
         4147d8  push 'Besturing'
         4147dd  push 0x2757
         4147e2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4147e7  call <void CStringTable::SetString>
         4147ec  push 'Slecht'
         4147f1  push 0x2758
         4147f6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4147fb  call <void CStringTable::SetString>
         414800  push 'Gemiddeld'
         414805  push 0x2759
         41480a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41480f  call <void CStringTable::SetString>
         414814  push 'Goed'
         414819  push 0x275a
         41481e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414823  call <void CStringTable::SetString>
         414828  push 'Kies een etappe'
         41482d  push 0x275b
         414832  mov ecx, <CStringTable g_stringTable; // name guessed>
         414837  call <void CStringTable::SetString>
         41483c  push 'Uitslag'
         414841  push 0x275c
         414846  mov ecx, <CStringTable g_stringTable; // name guessed>
         41484b  call <void CStringTable::SetString>
         414850  push 'Stand'
         414855  push 0x275d
         41485a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41485f  call <void CStringTable::SetString>
         414864  push 'Coding:\n\nMichiel den Outer\nArjen Beij\nRemco Straatman\nJorrit Rouwé'
         414869  push 0x275e
         41486e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414873  call <void CStringTable::SetString>
         414878  push 'Design:\n\nKim van Heest\nPaul IJsendoorn\nMathieu van den Berk'
         41487d  push 0x275f
         414882  mov ecx, <CStringTable g_stringTable; // name guessed>
         414887  call <void CStringTable::SetString>
         41488c  push 'Level Design:\n\nMichiel den Outer'
         414891  push 0x2760
         414896  mov ecx, <CStringTable g_stringTable; // name guessed>
         41489b  call <void CStringTable::SetString>
         4148a0  push 'Sounddesign and Music:\n\nCoen Lagerweij\nHarry Koopman'
         4148a5  push 0x2761
         4148aa  mov ecx, <CStringTable g_stringTable; // name guessed>
         4148af  call <void CStringTable::SetString>
         4148b4  push 'Project Management:\n\nGerard Brom'
         4148b9  push 0x2762
         4148be  mov ecx, <CStringTable g_stringTable; // name guessed>
         4148c3  call <void CStringTable::SetString>
         4148c8  push 'Installer:\n\nFrank Compagner'
         4148cd  push 0x2763
         4148d2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4148d7  call <void CStringTable::SetString>
         4148dc  push 'Driving Consultant:\n\nPeter Noordermeer'
         4148e1  push 0x2764
         4148e6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4148eb  call <void CStringTable::SetString>
         4148f0  push 'Frisian Culture Consultant:\n\nJan Willem Kempenaar'
         4148f5  push 0x2765
         4148fa  mov ecx, <CStringTable g_stringTable; // name guessed>
         4148ff  call <void CStringTable::SetString>
         414904  push '3D Design Consultancy:\n\nJeroen Brinkhuis\nMichiel van Iperen'
         414909  push 0x2766
         41490e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414913  call <void CStringTable::SetString>
         414918  push <a50ace0>
         41491d  push 0x2767
         414922  mov ecx, <CStringTable g_stringTable; // name guessed>
         414927  call <void CStringTable::SetString>
         41492c  push 'Project management:\n\nDanielle Raaphorst'
         414931  push 0x2769
         414936  mov ecx, <CStringTable g_stringTable; // name guessed>
         41493b  call <void CStringTable::SetString>
         414940  push <a50ace0>
         414945  push 0x276a
         41494a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41494f  call <void CStringTable::SetString>
         414954  push <a50ace0>
         414959  push 0x276b
         41495e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414963  call <void CStringTable::SetString>
         414968  push <a50ace0>
         41496d  push 0x276c
         414972  mov ecx, <CStringTable g_stringTable; // name guessed>
         414977  call <void CStringTable::SetString>
         41497c  push <a50ace0>
         414981  push 0x276d
         414986  mov ecx, <CStringTable g_stringTable; // name guessed>
         41498b  call <void CStringTable::SetString>
         414990  push <a50ace0>
         414995  push 0x276e
         41499a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41499f  call <void CStringTable::SetString>
         4149a4  push <a50ace0>
         4149a9  push 0x276f
         4149ae  mov ecx, <CStringTable g_stringTable; // name guessed>
         4149b3  call <void CStringTable::SetString>
         4149b8  push <a50ace0>
         4149bd  push 0x2770
         4149c2  mov ecx, <CStringTable g_stringTable; // name guessed>
         4149c7  call <void CStringTable::SetString>
         4149cc  push <a50ace0>
         4149d1  push 0x2771
         4149d6  mov ecx, <CStringTable g_stringTable; // name guessed>
         4149db  call <void CStringTable::SetString>
         4149e0  push <a50ace0>
         4149e5  push 0x2772
         4149ea  mov ecx, <CStringTable g_stringTable; // name guessed>
         4149ef  call <void CStringTable::SetString>
         4149f4  push 'Beste ronde'
         4149f9  push 0x2774
         4149fe  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a03  call <void CStringTable::SetString>
         414a08  push 'Beste etappe'
         414a0d  push 0x2775
         414a12  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a17  call <void CStringTable::SetString>
         414a1c  push 'Eindstand'
         414a21  push 0x2776
         414a26  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a2b  call <void CStringTable::SetString>
         414a30  push 'Punten'
         414a35  push 0x2777
         414a3a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a3f  call <void CStringTable::SetString>
         414a44  push 'Gefeliciteerd! Je bent kampioen!'
         414a49  push 0x2778
         414a4e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a53  call <void CStringTable::SetString>
         414a58  push 'Je kunt verder met het volgende'
         414a5d  push 0x2779
         414a62  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a67  call <void CStringTable::SetString>
         414a6c  push 'kampioenschap.'
         414a71  push 0x277a
         414a76  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a7b  call <void CStringTable::SetString>
         414a80  push <a50ace0>
         414a85  push 0x277b
         414a8a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414a8f  call <void CStringTable::SetString>
         414a94  push 'Helaas. Je hebt niet gewonnen.'
         414a99  push 0x2783
         414a9e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414aa3  call <void CStringTable::SetString>
         414aa8  push 'Probeer het nog een keer.'
         414aad  push 0x2784
         414ab2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414ab7  call <void CStringTable::SetString>
         414abc  push <a50ace0>
         414ac1  push 0x2785
         414ac6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414acb  call <void CStringTable::SetString>
         414ad0  push <a50ace0>
         414ad5  push 0x2786
         414ada  mov ecx, <CStringTable g_stringTable; // name guessed>
         414adf  call <void CStringTable::SetString>
         414ae4  push 'Gefeliciteerd! Je bent kampioen!'
         414ae9  push 0x278e
         414aee  mov ecx, <CStringTable g_stringTable; // name guessed>
         414af3  call <void CStringTable::SetString>
         414af8  push <a50ace0>
         414afd  push 0x278f
         414b02  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b07  call <void CStringTable::SetString>
         414b0c  push <a50ace0>
         414b11  push 0x2790
         414b16  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b1b  call <void CStringTable::SetString>
         414b20  push <a50ace0>
         414b25  push 0x2791
         414b2a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b2f  call <void CStringTable::SetString>
         414b34  push 'Opties'
         414b39  push 0x2799
         414b3e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b43  call <void CStringTable::SetString>
         414b48  push 'Speler: '
         414b4d  push 0x279a
         414b52  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b57  call <void CStringTable::SetString>
         414b5c  push 'Moeilijkheid: '
         414b61  push 0x279b
         414b66  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b6b  call <void CStringTable::SetString>
         414b70  push 'Besturing: '
         414b75  push 0x279c
         414b7a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b7f  call <void CStringTable::SetString>
         414b84  push 'Roteer het route kaartje: '
         414b89  push 0x279d
         414b8e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414b93  call <void CStringTable::SetString>
         414b98  push 'Extra help tijdens het spel: '
         414b9d  push 0x279e
         414ba2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414ba7  call <void CStringTable::SetString>
         414bac  push 'Muziek volume: '
         414bb1  push 0x279f
         414bb6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414bbb  call <void CStringTable::SetString>
         414bc0  push 'Effecten volume: '
         414bc5  push 0x27a0
         414bca  mov ecx, <CStringTable g_stringTable; // name guessed>
         414bcf  call <void CStringTable::SetString>
         414bd4  push 'Geavanceerde instellingen'
         414bd9  push 0x27a1
         414bde  mov ecx, <CStringTable g_stringTable; // name guessed>
         414be3  call <void CStringTable::SetString>
         414be8  push 'Terug naar hoofdmenu'
         414bed  push 0x27a2
         414bf2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414bf7  call <void CStringTable::SetString>
         414bfc  push 'Speler'
         414c01  push 0x27a3
         414c06  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c0b  call <void CStringTable::SetString>
         414c10  push 'Foppe'
         414c15  push 0x27a4
         414c1a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c1f  call <void CStringTable::SetString>
         414c24  push 'Nieuwe speler'
         414c29  push 0x27a5
         414c2e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c33  call <void CStringTable::SetString>
         414c38  push 'Voer je naam in:'
         414c3d  push 0x27a6
         414c42  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c47  call <void CStringTable::SetString>
         414c4c  push 'Moeilijkheid'
         414c51  push 0x27a7
         414c56  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c5b  call <void CStringTable::SetString>
         414c60  push 'Makkelijk'
         414c65  push 0x27a8
         414c6a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c6f  call <void CStringTable::SetString>
         414c74  push 'Normaal'
         414c79  push 0x27a9
         414c7e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c83  call <void CStringTable::SetString>
         414c88  push 'Moeilijk'
         414c8d  push 0x27aa
         414c92  mov ecx, <CStringTable g_stringTable; // name guessed>
         414c97  call <void CStringTable::SetString>
         414c9c  push 'Besturing'
         414ca1  push 0x27ab
         414ca6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414cab  call <void CStringTable::SetString>
         414cb0  push 'Toetsenbord'
         414cb5  push 0x27ac
         414cba  mov ecx, <CStringTable g_stringTable; // name guessed>
         414cbf  call <void CStringTable::SetString>
         414cc4  push 'Joystick'
         414cc9  push 0x27ad
         414cce  mov ecx, <CStringTable g_stringTable; // name guessed>
         414cd3  call <void CStringTable::SetString>
         414cd8  push 'Muziek volume'
         414cdd  push 0x27ae
         414ce2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414ce7  call <void CStringTable::SetString>
         414cec  push 'Effecten volume'
         414cf1  push 0x27af
         414cf6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414cfb  call <void CStringTable::SetString>
         414d00  push 'Zachtst'
         414d05  push 0x27b0
         414d0a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d0f  call <void CStringTable::SetString>
         414d14  push 'Zacht'
         414d19  push 0x27b1
         414d1e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d23  call <void CStringTable::SetString>
         414d28  push 'Gemiddeld'
         414d2d  push 0x27b2
         414d32  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d37  call <void CStringTable::SetString>
         414d3c  push 'Hard'
         414d41  push 0x27b3
         414d46  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d4b  call <void CStringTable::SetString>
         414d50  push 'Hardst'
         414d55  push 0x27b4
         414d5a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d5f  call <void CStringTable::SetString>
         414d64  push 'Kan benodigde componenten niet vinden. Plaats de CD-ROM in de speler.'
         414d69  push 0x27b5
         414d6e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d73  call <void CStringTable::SetString>
         414d78  push 'Detaillering'
         414d7d  push 0x27b6
         414d82  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d87  call <void CStringTable::SetString>
         414d8c  push 'Probleem oplossen'
         414d91  push 0x27b7
         414d96  mov ecx, <CStringTable g_stringTable; // name guessed>
         414d9b  call <void CStringTable::SetString>
         414da0  push 'Terug naar spel'
         414da5  push 0x27b8
         414daa  mov ecx, <CStringTable g_stringTable; // name guessed>
         414daf  call <void CStringTable::SetString>
         414db4  push 'Textures'
         414db9  push 0x27b9
         414dbe  mov ecx, <CStringTable g_stringTable; // name guessed>
         414dc3  call <void CStringTable::SetString>
         414dc8  push 'Laag detail (langzame computers)'
         414dcd  push 0x27ba
         414dd2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414dd7  call <void CStringTable::SetString>
         414ddc  push 'Normaal detail'
         414de1  push 0x27bb
         414de6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414deb  call <void CStringTable::SetString>
         414df0  push 'Hoog detail (snelle computers)'
         414df5  push 0x27bc
         414dfa  mov ecx, <CStringTable g_stringTable; // name guessed>
         414dff  call <void CStringTable::SetString>
         414e04  push 'Achtergrond'
         414e09  push 0x27bd
         414e0e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e13  call <void CStringTable::SetString>
         414e18  push 'Geen (langzame computers)'
         414e1d  push 0x27be
         414e22  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e27  call <void CStringTable::SetString>
         414e2c  push 'Laag detail'
         414e31  push 0x27bf
         414e36  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e3b  call <void CStringTable::SetString>
         414e40  push 'Normaal detail'
         414e45  push 0x27c0
         414e4a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e4f  call <void CStringTable::SetString>
         414e54  push 'Hoog detail (snelle computers)'
         414e59  push 0x27c1
         414e5e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e63  call <void CStringTable::SetString>
         414e68  push 'Effecten'
         414e6d  push 0x27c2
         414e72  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e77  call <void CStringTable::SetString>
         414e7c  push 'Weinig (langzame computers)'
         414e81  push 0x27c3
         414e86  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e8b  call <void CStringTable::SetString>
         414e90  push 'Normaal'
         414e95  push 0x27c4
         414e9a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414e9f  call <void CStringTable::SetString>
         414ea4  push 'Veel (snelle computers)'
         414ea9  push 0x27c5
         414eae  mov ecx, <CStringTable g_stringTable; // name guessed>
         414eb3  call <void CStringTable::SetString>
         414eb8  push 'Zicht'
         414ebd  push 0x27c6
         414ec2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414ec7  call <void CStringTable::SetString>
         414ecc  push 'Laag (langzame computers)'
         414ed1  push 0x27c7
         414ed6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414edb  call <void CStringTable::SetString>
         414ee0  push 'Middel'
         414ee5  push 0x27c8
         414eea  mov ecx, <CStringTable g_stringTable; // name guessed>
         414eef  call <void CStringTable::SetString>
         414ef4  push 'Hoog (snelle computers)'
         414ef9  push 0x27c9
         414efe  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f03  call <void CStringTable::SetString>
         414f08  push 'Erg Hoog (Zeer snelle computers)'
         414f0d  push 0x27ca
         414f12  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f17  call <void CStringTable::SetString>
         414f1c  push 'Water'
         414f21  push 0x27cb
         414f26  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f2b  call <void CStringTable::SetString>
         414f30  push 'Laag detail (langzame computers)'
         414f35  push 0x27cc
         414f3a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f3f  call <void CStringTable::SetString>
         414f44  push 'Normaal detail'
         414f49  push 0x27cd
         414f4e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f53  call <void CStringTable::SetString>
         414f58  push 'Hoog detail (snelle computers)'
         414f5d  push 0x27ce
         414f62  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f67  call <void CStringTable::SetString>
         414f6c  push 'Je kan een van de volgende opties uitzetten.'
         414f71  push 0x27cf
         414f76  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f7b  call <void CStringTable::SetString>
         414f80  push '&Geluid.'
         414f85  push 0x27d0
         414f8a  mov ecx, <CStringTable g_stringTable; // name guessed>
         414f8f  call <void CStringTable::SetString>
         414f94  push '&8-bits textures gebruiken om geheugen te besparen.'
         414f99  push 0x27d1
         414f9e  mov ecx, <CStringTable g_stringTable; // name guessed>
         414fa3  call <void CStringTable::SetString>
         414fa8  push '&Mip-mapping gebruiken voor een rustiger beeld.'
         414fad  push 0x27d2
         414fb2  mov ecx, <CStringTable g_stringTable; // name guessed>
         414fb7  call <void CStringTable::SetString>
         414fbc  push '&DirectX 7, DirectX 5 of OpenGL gebruiken'
         414fc1  push 0x27d3
         414fc6  mov ecx, <CStringTable g_stringTable; // name guessed>
         414fcb  call <void CStringTable::SetString>
         414fd0  ret
