Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577789;
	b=XZA+Fu+YqjOYr2foXIihKScD6JzRLPAwG4woT3Qg+YxsnV6qmd0e4CcVETwado9jrdHf
	 SQx56BcUsZ5+UdEzfrY8OAvNdXkGME+CImP7EDrJNBWSEDXFYbvQCFTTmHIE1lZ7XAS/n
	 dF6BKmhUQ9P+5xOpNKGz6a9ksColaBxWqFk2Bszt2G+p4VW15rxwMGA5rktr/Aq2a7ZEL
	 NSPjMY7dZ/XrCB88zoS7U2zUkySA0rcAU8L0EAUJK6fMML3tWTySCZHuHx1E1pv2lc0rB
	 KpIkO+ag1sdwbyBjH5ViAtuo/HYHP3snEO2rWNWTgppD7NXqFoePwQ2TWMXYAPAfJ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
	b=H7ZR0iBsHbwRih8j+Ny1P4kpUOdJ6sKH9Fm4nL6zB+sJAI9llYeKN5KiLZzgnldaJ2mu
	 nfcmJsirGGW6WDEUu/4ux48hB6P3qJHz/ZSLd3OLzKC/I+uOn1d1YQNsxLKasMGD/nqo5
	 lKFfcP0DqkM0Mjzo9KuuXPxWTigps0eoPHcmWEGaaLwLuQtVtvFLW+W1B+VhH+s2GEBgX
	 an0LTrABSREz7DWE5mLwu0JlJiGIMMkNZkEyyIjIXRppD+r4SODYGGn33ze2/mCZujGvP
	 GGkpgXr0TTPpi3EogrICSN5ppGR/YPuwwIzv8dHiuv9BaYPmf25l5wf+fN6ZshQSpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vy81ZXHv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD19C606A31F
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 17:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD19C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vy81ZXHv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso25736655e9.0
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 09:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577787; x=1797182587; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
        b=Vy81ZXHvuadNoNiTbPX8HdTMdWpTFLtJiBq8KF+Af2dkf2KowcSAt2eemTDfrhlPF9
         fDToQsyjiciZvKU74XzgGdF3MugmPdxdljAxyvHXZzAtii6CS5o7DIzb3vA6WhKQoC2+
         qOnWzm5J4MbAsVdX7iOt09OxH7ykNj6hv5WKk83qZQXi4ZUZ441ht0v2dnWubWwvBlZs
         W9QzpGCUnPcF7AnlcZkQmxaGh2xGaquj8rRfL8tIMUexaOfv/DMUBkgWUoSnqjlZB5Lx
         e8C6Xy2rSaahtHq+nQpOJlRCLq9lJcTVaXZR42k7U+7Dku8UMJoyQGRXg90j35GXk0cg
         y5kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577787; x=1797182587;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
        b=chpDwSNI9vLmWqEh2OB4lJHYiNJl0K1pGfD9NTAkbBsSVxrmPlxTL1CT6tsC32i5Ni
         iw/nvdChY06Qt5FQHgWSyPhmfjZFpelYBQzgtKNJwv9w1Ys2U5VhheqyBrcJ/G7oR5bS
         T7isOoVfVtkco6bG5FvRm29SrTEh0+YfUdXMbWyh2h1WcSZ6fq4WZRmtVm+y2n3NoIAx
         F2lX0KEuBV5jMy6l2lGE+WpRHzAECa1miYO5wgCocc4FfFp++ALWAc+1o1lMsMAratSc
         NJvg/82c9bAb3QcoFxpCK83JTKKQ7rSvoVOBbFcAday96JW6AoUcXHtU2TCayn5atr2H
         PWPA==
X-Forwarded-Encrypted: i=1; AL+hErHQ7MP2Jz0/3J7k6uLMxTasi6deWxp3DnYkpBhT2OLMeR741CKw7MZiYR3AXWV6+BVPgIVY@lists.linux.dev
X-Gm-Message-State: APuU4Z9x8ScDsCeqaxmP+YJaQV1CQwtFJCnUt1KFxvMEsZ6cWosDHxok
	HC9Q6ur1BE6ygokQMpWhQUW7OLwHesUzMYD1PS7AsuEYhFvEWQjfmpxS
X-Gm-Gg: AZFdTZf+lmYeOE6XVVkFUhLrCa9aC19a3FkkGr+vB6lF3U51wDhlrJXELaKHXOOQ6yl
	8O/qmsu41Ru771/kzCzSmed4A8ZttRC5iAqw/9e1NUCIccBrVKMthQMk+/TqejBImOoJpYFD3BI
	0G6ib1fSv9DYtx8psiIxLuUhmuYoAoK8Pdy12jP5H88CFOo5hvuXAYUcxJTqPyqOAuKRn5nsCzo
	h3EBp/zxfFcP9EtV7qtW+yCL40rdGZWhjYgAnn8WFraf66Mc8WqoFUDDhf5qrznoRM7f7sSvYJE
	9B3OqOuOPtYyNCFpWzYXYecOv22yJKO0KvzMXMPnufvoJNHaXZPflJyDMAmYi36TZsrTXMz9hrK
	AeEjiQtLd0Wy5YcSMLFAA7vUz/na69bdQN5eRwdd3tEo2QG6z6Rqt2b9rVGKCA4mexmZ3IiGg5T
	B7JXf4lNK9HeJkymzvwlDiMeRKQYZb44LV8oQgRsK6zJKlqIhcokKaUBHF2RFv5S0C8WAP7m/RP
	nBvc9hDoPH804c30kmC56cv8Dbq/fXnHI2Tiv+lEIVfgYCDQa2qC5jQgSsaABMdD9bx2C2rhHnn
	1HWdlEKVtEN1aIl1I3Vf7g/ARA==
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr153096905e9.2.1796577786970;
        Sun, 06 Dec 2026 09:23:06 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm91720495e9.3.2026.12.06.09.23.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:23:05 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 18:23:01 +0100
Message-Id: <DNDTO6YS9LR8.2DZY6RHDIK14T@gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on
 get
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
 <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
In-Reply-To: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>

--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 6:11 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.co=
m> wrote:
>>
>> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>> >
>> > Add transitional get_only_masks selector in file_kattr for filesystems
>> > that want to advertise their read-only mask on GET but don't want to
>> > receive masked requests on SET.
>> >
>> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
>> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr=
()
>> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>> >
>> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>> > ---
>> >
>> > Amir, is this commit message correct?
>> > This is what I understood, but I'm not 100% sure.
>> >
>> > I wanted to mention the actual bugs fixed, but since I haven't
>> > understood them that much I didn't want to just leave the robot's
>> > explanation in the commit message :D
>> >
>>
>> It's ok that you framed it as an API patch which ovl uses, but in fact
>> there are no other users in-tree at the moment, only a future one,
>> so we can frame this the other way around, as a property added to
>> solve an ovl problem:
>>
>> ovl: do not accept masked fileattr set requests
>>
>> ovl_fileattr_get() reports the real inode's masks as its own.
>> When the upper filesystem supports masks, the VFS would send
>> overlayfs masked set requests, where fa->flags only contains the
>> flags selected by fsx_xflags_rw_mask.
>>
>> ovl_set_protattr() treats fa->flags as the full set of flags,
>> so for example chattr +d on an append-only file would clear the
>> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
>> not catch this because the request does not select APPEND.
>>
>> Add a transitional get_only_masks selector, and set it in
>> ovl_fileattr_get(), so the VFS converts masked set requests to
>> unmasked set requests before calling ovl_fileattr_set().
>>
>> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>>
>
> On second thought, after seeing your answers about failing overlayfs
> tests, I think that overlayfs should not report masks at all, instead of
> reporting the masks of the real inode with get_only_masks.
>
> The masks of the real inode do not describe what overlayfs can do:
> overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
> does not allow changing CASEFOLD, and before copy up the masks are those
> of the lower inode. This would also take care of "bug 3".

Ah, nice, thanks.

> So in ovl_fileattr_get() something like:
>
> /* overlayfs does not support fileattr masks */
> fa->has_masks =3D false;
> fa->fsx_xflags_rw_mask =3D 0;
> fa->fsx_xflags_ro_mask =3D 0;
>
> This should be done in the patch that introduces the vfs interface.
>
> Then, this get_only_masks patch keeps your original v5 commit message,
> without the overlayfs part. It should document the future user f2fs with =
a
s/f2fs/ocfs2/ ?
> link to explain why it was added without an existing user.

Ah ok yeah, I'll add the ocfs2 thread link to it and move the ovl change
in the vfs patch.

Thanks,
koraynilay

> Thanks,
> Amir.



--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxWZ9QAKCRDmj22qf5IG
XKHvAQDeWJtbFhcRcZoW4YB1TcDe6ZVF9U188dhuJDwf85VX3gD/UKv9OPF7qIIH
EuDLyrIHxgRrI2XSHrZh7zleG0xfeAA=
=sGcO
-----END PGP SIGNATURE-----

--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1--
