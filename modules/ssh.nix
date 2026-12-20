self:
{
  pkgs,
  ...
}:

{
  services.openssh = {
    enable = true;
    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
      {
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
    ];
    settings = {
      HostKeyAlgorithms = "ssh-mldsa44-ed25519,ssh-ed25519";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      X11Forwarding = true;
    };
  };

  programs.ssh.extraConfig = ''
    IdentityFile /etc/ssh/ssh_host_ed25519_key
  '';

  users.users.gep.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID799rcrUU09obAHEqsXteQxPYIedCFlFr3tf0XDDowM gep@geptop-xmg"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAlgTtQ5Rn3QY/Z3juAtTy/0br4eSFQPLtB+caSPCX6iUuZGvcxThmbyicCvUbhnNl2/qH6/P7QMLtefNJMd4qj2rJl9aL1DNTcU/RAhwHV6zc9HkNrnECMr70DGVM+K2IVtObSFmYCS2zIzS3xWCh5MmKPud2TIon6hW+bRu1Cl+zmzCqNNvA3F2KLYAKiO+P1wi+AyuDeFfW6E3HcF6j1MRvrYTE8Xh/fTCETukbHTbwHVt38Kp3QnI3lFLS85lbQn1ZS64wrwPtd53I0HKvupG6YWXobJBP8Z/oLzfecadKk3RqK7GtltDFdV25ROLbqRd3XDSq6Kjz5RSDiYVtnEmlaVAi/miXMI7wFFx1JBt2OUxgRcJQp/w/o14u93s16lxrWKqIHErG1yMxysQOIeif2ZAuG6smKPp9CKfo1JlY2nhYu0bfLb0UmWRg3u7GwqsNfz1WJDVQEp9a1vtNTMHVYxJdheJXODA7SV8p1ZWkUaN2JRyAqjXPpYw3n6lpWyG2+vYCNGsOXyu3ksayRRb272aQ1wG2FsGBYLh2oIaIr4joRRKPOa1Ne4bYiWMK7lZlEDcnnZOTgXZkmF3NtV2wKebZ1jhh+IVmdhqg1azLzypzAd3jihEbfj5qJY2oACDPX7ZwzdwbD9Amwg+WUAA6VeI1hmevn34S8D8Vuxk8zkwJqSmUvfrDW/z5Bg7frqiE3onianCjoRpPMrvz5cmi+HMr/uaKTf20qA64kdWABwOqQ5NHucTS2FlA3rOGeJ6XVm1lW3WcO/M5+RexPcgXQFDh1aQ1363Aw+Vm89C+aO90ZPwqNmXVXLnVAUrdoj7avkK26Ciy7OlYTqKiAuH6dpHqOvybM+IyxExpOg/bW2qZ+AoUpHg9a4HVwPRiyZ5itF8tWCDvr9KHoq9ABX14nNI0red/OWRPYGD+JfNgwV3RHCv6EwLv19Ba7Lj7mupMg0g1Xi4j417KI6lYHrdobVFhIsEnEDtXQbH9CLR7xDT07tytRSfS9Dj8PqN3Tc25TY6WdnjY+nzXDLSLF1wPWAurobSVXspdphU3+B2r+75pfM+OqOatMckoa4oYQxQ62Rhjgcix/z65YzaUPKfkw+NkpWW7MlIX1vKsc3rArzdkdyyF4hKDNcoVQrk0uUbq1Gbs9sA2FonqHauZJtXpWeVVMH70jxMd/wnHyjPkIUV+NQ3Hqg8OfiO33mwmnPj1EVicDXTUe/HU4Foa8QDoFQdVYazWhPZdV25JtrB+yziwtMS/KlXMZEpcepM+sH0IVePUip/PJTyAuB8xd3X5eZXvqBAwHqKzhMdvYoUWObAPshMMH9oGBTZKG6F7nT1aAzusWKnO8es/uyhTGihmccvZDNN8oX5QcfjXWjhgG+uP0PY0NsNDNb4YVpOlQKg1Wt+e8w7kbaUUVF60RZYTvy6WHwpPC926TJdJmAlz0LhS9MUd4CtzqehbkZbiBFhgPDMFILcHBiz/U34yJllzOfeY0/54LiW4Xe/O29JwmbPtYbcdgGnMakR6PBi3Szs0n3RXTGHuBHNnmoxvtpmL4wHqj1lIivnD2dr/PtY70BtFMVtHqr3WD5yTv2qccs2v6gLiOoEVPbc9BKDvJ9VMvpHbavy4uT0oUcStlTRT9WRZShlu3taOKhs5mgKwc3pk6Qu5tYzAbXCeYt4MIzwcKE8UfDl4KAtnSrk83p/LUw4V+NFAbmu4gkBcHebjhueht9KYdJklLVHzZbWsPBkjcyxpVTC6EkGebkYE+M7Xkq/k9MpWhE8e+tekv49C gep@geptop-xmg"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAbDt4o2HwPry7W6q71ccF2xcBb8+w4V3MUG4Q7z/+vC root@geptop-xmg"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJJSiOYxVIEi0pFsTVLWrIEw48u97+I6NnsCo7uI9MA9 gep@geppc-2"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAxlgdauw1PuZrcXseqv90yT7Bwj0bOB2BS11Jc2pawjtrva/SOoEUJDZEF6tXMfaCXKkRiQTJj+HdBFEWO7diJfjwym89gTi7kF43D6vZBLJgvQJirwvT3/3M7UQTrpcB5giyk0hHzyd4MMVoSIkROHkyFxjrjCpVBTWm6+JBAe4+Ajx1ubN9XSAxjyYSMWnj5ozh/lQCm/5hN96LvpbJgTxPe1IlCZEVrdGG0dS24kgEl6mpZ8z2GFfHzWEXQTId8kSBVz25WyvQc83X2EXanzrSJzKEWGa7NatNbes+atCmGj/CPOMcPWMfBH1x0f9hLN9COH5mopXfsBeEtHGQh+qv9S1wPn2R2+arWGKhoC0mpOpBOt09aSaHVAYviHHEC8Vk4sUTvrTS6mSzzrR9566RSBbMNwLviPRKbjEd7daYLV2MXq2lx9hRyjcxnx19DUKwJIe4igH8GSxWirTP2E0fS9hFihM5J1JjUdkUQgQWcaKnBuaIKMqLLQ0QkxV9WmnrZ2AB0bM9aqKCiQ2GBg1Nl8B3eWH/z9nj0PdDxfP65EC8aMSVsqox0bAZR4u8EVY0YsxFJS3CJI53s+2kMvNAWMx77KV9SX2QBbxR1+34+nxgHb4ifRhOSL04S2f2Kk3D4PVzto2dsPj8TpUqJz6GqT0VSTNfKW5T9uGjYwU8T4++NfMzLSCTiQmEvllBGEwMZdEeCSDyOSpIrB5+aUN/ALDQRWhp3QSAm+u6dKu3OBpaDBh5MQ3Zvf0VXrkBOzbcT0aXbyzZ+ekdIGzZS93GmbMMWIIkvsFDmIgmSDYfEdDK2kPPEi+lmcg5hWORPa3bBTGHLLtW4E0/+X2Ubx1hh/BtL8JbG215aHT46csdqevqeOMr2xfa+XyrTdJw+jYwZRIzKl6Riy5ftZXPOHK3SnYM3Y9wJ497kVd328eDcrQUquA8cFSl4Q61eJPtjm5wHwbgoTxZOrn8RuzgRoxfl9wDQsodrPUX+EXgGdVEwX2lxsRFT5kNBBe7S1WJfuZJx/DwwxYgltJh5K+MG2WH0cBYQuS98JVd5RUqaCRNLm0TG9sUPg6A3Rv72t3h67hnf/aCAtg1/Ls105BWcqrYiBoGuJjzOcHMdlL6JYMhVRUDA4zg0YkmYtwXCeQuxtnY6ECCS04qBAlg3IRUJ4vDSC1RLn780q5EDLMUxMaJDKmNsEQhp74J+xXKo9nnhF3+5DCfhru7KebSYO6lFukgEGYteEBzwI5DmB/k4VNh3C9+I0oVS+K1FUaE8Ao0USnAxaQQ1Ils2GoxXHbq2+FMve9vOQW26O0qAlWIelcIHpp6xVPa0lGh+X48EDxGzxQblnBjFkH4yvS0ki20RCgQXeibwL4WDUju9LC1ls7PY9U8uewY/Dzh39BsqraKLDSoudEidc0/nk9Dc9+e8RobwJ+P+B9mOfpeKcTQaF2d9oh2xmB65iXEWODwjCO9yffqm6NFgbULxkUn7NVAQjVBulD4i0rQL3ywj4ZyIYCxxMqCISZdk3rkIjmqByP382qI9gjL6wAsywpMt9eLxxUVEHacniw/LdxQQ9eQ/0l5sXV+U665RnUtG3GHI772qludVHmiVtKCFmHtUkYWyrlmTFF6A/+484tCAmLaZTMyDxO6B06DlcjgwSzrTtbHks6Qi+xVh+Q937CKoCMn4b4Jk1RMrngO5/U9/4faQqTbrj2UOh2kgGp4tBquFnHCA00kbgoC4PDHkStahI21tb5wdExApy8IRehZSN77L1DejArf+DtMdFplnhofe6FJ gep@geppc"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPF1+QvkqS0jAw0q+lRDmN8OtY4ADKm1CxsVnBzGYfZL root@geppc-2"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID3olHivyTuztxmwefBJ5EtsaG2Kff7kDGVUacrFMIFQ gep@raspi-doboz"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAXCSGpnTt2NbMJPlsc9mZAkcf5CVC90Heu870D7tvnRxLruCIdJyKDltshCXxgkAgA3QUNFykwHaO/8oAl5pw+Ld/e26VdESzPNy4meYJbGJyjQZTTuqsiaOs9o5afi85MJxLqP30lv8XjqB1tCb62Z9AVT+w8XluHaPMbvNwg6EVC6my/+gvBMQhmrJ0wfJjZGgFTGwvaMy1+LUOnWDvgEVxWJ/DG4D/lUqKN4zaSJa6kzZYyZc14MyVRxxMJ5JXcMEIaOrcM1GIhirYlkevh+hsdaqsXWdByLzrXFVYaHZO+Zv19Z0fAsERr0j6Wivx9mxrKq2Mr5EDeETOlgsd8VoMueF16sqFTXTFI3g8jsXWgc8b3kctqmCBbM3bA8LXeRgyTPE0mJaOrPTJYDTBw54tpzUJsQyhyswUm1fwWtHRJDnipJwq+bnP2UoG+d5fskZfi1r1abWTCjQBwnx1wjClaL8OaWBmDwJPoMOQ5KaqHKVBd26asqX+vQubY9XaxEfrcdaKzfmMtDrey+Z8VVzdtPifzvifVqO78AQW5Q/hcjNWWB+B+RfSknJk10i1FlILxBIlRjA7tfGbze6b/+JX6Dltvt/xr1S93bYT3g4VG65WiE0Wbps6x4hDAFmIjj+GYjFurYCXUkpjgpMifJbQI/xOhfxwlPQaQfeon5W88b24WNMeQOqwmNAEllr7rEwuZExxuX44rzBaLA5Ci7TTqzdQ+7ryNR7JL4V5QP891fQ2M9ux4pBeuCCtfeJo8RaeCoxqucV5qc4BgVFR2/ZhkHtNWfpJIivpuhxaruiVP9PFnHb7TgiPXnrdvEPjR9eLOuTUJsderC32wvKo32yj/ECynIPHHc8fVfbOiDZoat43XKkRwVZBQYy+KipzrnloBvvls4OZ/ofrjB0u7WU3PSlZ1gewdF4kQLlpBpMS9vpsa5smC3ztMq8zGQquMzgm3xrERDYXNILSSO+FmgTVnvNC3ZBZ6Awk4ZCLfa4WtpOk/6Nsl9dMQR0lqm0gMzGe3Zh955FmK685QqqunFuJddLV6cQXNxhXeuzo2PNY35CZ/mGfkHoJ9xbGdFhKEmGVcEVYdtDwrTMLZWao6bVgYchRS6ZHKUfzlf+dkw+vaxOgdQ5Uqe5T1ew/sA949Y/nS/YobcX140axjBYxXIkaJfnpp38DpPd6im+pErYhnpaAy8H6jJFvlB8Crl+18Y4xTzgi+MZrrYvHneQLWc5cG1abmcecqSHzLpwXQV8r3HCaMBDDPzHUEkZlwo540hGQ2awcELDxwanuHg9+4lrqo6QIO3hLtx435bAHyq5Ij0zOt865TRuUgzlE1NjCbu/g3T9PEjAWISWlKW1ti3DvStY9zyrH4UsFaJAeHLspaMV/SMThrOrJ9rzPRy8y9D71njAJ8zzT1dW99Rb+STfoCx7Jt2ly4gbymD8nguZz9kUyFdJp7b8a9oRGN26vke1yLKhuXOqxSk8p4fyXKQe+cdfJbDV1VDe9Ay2n/Oap0b6d06sUK1AZMIrUgQfnbmR+P3mU8BpglFBNz3R5qRthVdVjArs5rHi464/WNI3OZnX+wfhobU1yvisCxsYwCMNvpnQGIMYS/1UMtIiJExXQ2uQrwpMxvareb9Tl8Wrl4nKfCByI5hGQLBvaSRKEusdK6yVvo3N+LkugglTBgmchl6B40uPmgLNdLtlb9DGuffWE3D0Q/IA3fnf7HPoiwI8d0RhCoTMZfhHPz3vDtMqTd4O+HL8YbDMQN51/S+4lwYCHFfxreqLiIDZlIV/j gep@raspi.tchfoo.com"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGp3MDIeetPKbS95IkRhQm/4Q1tRKd8iVKBcNaWR2TIk gep@raspi5-doboz"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAVrp8RNjBWohF42MAsxl8UcqAazGGfKlkKlXaDCxGf7sxY8vofTBMoS9UoWVcc8OG0AuoiBHnjxuiEXNL2Gv4o0KxnoQFuEv8Dosqa/rwRDTYK552jLGSgz8FSJ/ztdv093DJtbUrV9tahrQLj1oVLO0b2wX5H500n2XVHNq6EDOHlSam9ygjcKR8cpMPyuIRxopR1DKmUjOVeyCSQ2sccul4LTKJJY1eLXRZUzCi6EcpQCAmf6zVXz/pCJhoN2s7xpIG7vgijqu7ntY5ngcBSRZBFYUDdnyAfI6Uco9PiBGSSgzXURa37DOUhLcd8wdV5D/3qUQ8ORBkvXVzlk7dp4L72YL2JB56TZewx0Z4JIvzvv55Bz5SqWeAtk6ceLIjX+5FV/2oivOOGQljLPn6Che29X3RpgF/2DSHpcD3HicH794JC27U0rvUufVaUoPAIPpsBRNMzPuzppLYp1CfuAcAMYlOPghBAAiWbKbNRb+11HBV7Mrw9dJ+7USyZet8LF7s9PMxXJWCSVEcGEcW6nbqF2+E+29yJ09/nz1LRVgePpjIEYDYMMqOyIom4EjSoX91y0/8ejDXbC5bPALxbImSsFjpfSh2Zx8NB30KkVz2uPQa7qhiFgUpNG+rlAovcPFieZ5fTfIOq/WWlRXlLRg1eTAtWlA7f1q5I1cKb/3k3vzh9buPIsLVDBz+kPR5pY2Vy1V5YqJf+GrbNOHbCx0r3p5/GjpYSEbSqGuCBo1MK6hYXp8WVCeCWQ17PyAlNEcgy4VRovZ4Nb/0VW6sBpNNlQB7WAkw7xWBCWwnehUkSh5RN55RMOahw/tDANeI4zYeEAcerqOVpNtJsvqQYnkyCejlmWRpVt/4zTQ2C5JIcZ4HmIFu+OUG1f3OSEuHod+oidaPM3n36GICyToZ9puWnW89uGHyhYpEnEKdQQw1d4zTooJVdIQQMpLvyCEfPM0PHSGnPcG2IiiQByqr8U4eJ00LoL9Si3dXwONMorcNNIo1htEzhzJo9nVrrX5OWzAlmmu/h0EEaMwkb/5YlntzTxtEusQjQiD6SiTpyTREsnNXrKVGRcfjkozW1mqC6jIS8/0H4+vELxKV11l2l2jyH3UGywmToXTeCTBfDcA4yPb0+oTFJnR8LK9CHMJX+e2iqkLQSH3MFhFwRyGtbh2D+hlOc43snxR+yCkNehtMfTnYE6uRP/wh+K4N/CBf/wipp+UyAbSThUmGdP+b2pnCamEQrOAiERxNhOBD1lM2n+J3hSONnPJFD19A5DyQeeRaqghBUEtJxHCV18BCwRdcqMnSq+pRTN/rzIOpujjMyDBdCaemZdPIY6fJr1KKApdzv7O4LcxNJ2AxykieQihe9aoUfT+jpCrz6y8tQHc6VzBMbVxOYGtkn9LfDvJ6QMwB9xGy6ksGXZBQ123EmT78oga8qrh9+Sd2HIGiLUsCvA9MfMUl2B0bY50+eo6czIXeMnFWp3fTlJZH75rF9JxnkZhg2toxv/vi2avaWgz4VgKHHSR63yWudzidgEwIvBoIoP0vdcpKJumW4PNblAe3e7L4DeSgq8LXpWb0mPZNYB4UAtQgHQMUuSPDNm5AD/CEpOsWGUmgjJ6YLD0a98kYx7BlozrsniqJOBNKRf3MNKi64x8VnEKn6OgYNnovKg6BHqG4H+2fIVLllA03tkPN+lY2E6qhr0BaxODkBrG+pdn7qXNMbI0phcRRd5A2surLxnliVb68J9slWX5EURsmjANKozSVpVekxFNMTEm1a7girCHPNNqJSMNusLB6 gep@raspi5.tchfoo.com"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDPvctVPA1R8A9t9BceYHJeTqIJc4Rkp0NnP5IPqJnUv gep@gepphone"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM5plUDJC9i4F1FG7+lZvWFyYDhse98E94usal1yr3gE gep@gepwin"
  ];

  hm-gep.programs.ssh = {
    enable = true;
    package = self.lib.maybeCachePackage self pkgs.openssh;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        StrictHostKeyChecking = "accept-new";
        IdentityFile = "~/.ssh/id_ed25519";
      };
      "*.nix-community.org" = {
        User = "gepbird";
        RemoteCommand = ''tmux attach || (cd nixpkgs; nix shell "nixpkgs#bottom" "nixpkgs#git-extras" --command tmux)'';
        RequestTTY = "yes";
      };
      "raspi.tchfoo.com" = {
        Port = 42727;
        ForwardX11 = true;
        ForwardX11Trusted = true;
      };
      "raspi5.tchfoo.com" = {
        Port = 42728;
        ForwardX11 = true;
        ForwardX11Trusted = true;
      };
      "grandma-laptop" = {
        User = "bzsuzsa47";
        Port = 42727;
      };
    };
  };

  hm-gep.services.ssh-agent = {
    enable = true;
  };
}
