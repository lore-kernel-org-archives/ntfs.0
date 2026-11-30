Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047829;
	b=r2gRjhSCHfnon2AwHsIZUxxCgsAsyHlmzaKBnR6eqbByu9XysJ3YcFK8BhoJbuaCJa+I
	 +ablq7SiMpKPtOrcWKv/+h3W3vevSHXt7a825QDwoLYKh/chJLaz3yrmIo+ZjwE9x8at6
	 IQRbUnS85Mxgu6e20XoL8D7Ez94gSB2sRAXNkuKo9+nvlt7JRNo368z7wbxZX8AMi8FDd
	 rpF2OHnEIsjkMbQlL7XCKdiKNJnBcuG/BfZfANCs0jdxnB9ffl3rP1pWaOxJQM1PI3dcH
	 FmDcME81j65DW0okX9Y/84LUXVULdXUynht+W8bA6eLX3rC3qB+3OfKeS5ff5ONYNiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=/UV+OQF5bl6qGUoRDKrt6hQOnPRDL6xgV9CLwhv/ZFU=;
	b=z/aEBc3YR0CMWb4tbSxMff/XZ6Eb2h3I2PxqZYcVg1XaGXnVerFLa+AS9765/jea34ge
	 NGAfgTNVRdgDIyCcl1kbj9J1rs52iZbqJ0Lp3EEy6Krl4MCzTJQrckckakX6QugWJKt92
	 AivoFMZNJtrdyWKX+QHnFtOZGGgj6jpameTT8VmzVoVgEJdkcQ+O71VQM4pSbJOo9/fqi
	 Twax63F/2rECH2PBDE8mVHbdynWo2tPhgPwAYjhBF3Mf9YiaCnd4BCJODS8+6ZFFlR+gD
	 z6InWPI2aKMPjxksa938z29zx37FGhQiZdY6UB5UzIPyVjSOhfJf+rEGv5EoEK9zIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nlx1/+yk";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B7606A33A
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 14:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837B7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlx1/+yk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso105430735e9.1
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 06:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047828; x=1796652628; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/UV+OQF5bl6qGUoRDKrt6hQOnPRDL6xgV9CLwhv/ZFU=;
        b=nlx1/+ykOJXm8/FGO9ueCutG9Y+VM8+FmRFvObWLiw/gSObwI6DWNDTcXcT8p8dKAy
         3cePU0toh4Ipoe6pDQiKypEhvGSL7NB95Ib1x6wMedZNCFR0/IkagMBTiqj4NcqVIHRP
         BezLmKQPbY0xD2TGqRd28pWzSuSpt3B5MBtf8aS/bmyVKKKHzVaQscirJTH1cGIgNO4a
         M1MTkgIKN173OvTqMpARKsU7LxdsFfB1Q3MEqrmn2k6SYNnkC1qdQ2eEUpAdrVD7m0jk
         Ev+52jmdoeKgUCpNehzfjGaULWDamh7TBcVLI/gOB5ptE2yTRJ1Ip2CNoXlRYO4+IUXl
         75vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047828; x=1796652628;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/UV+OQF5bl6qGUoRDKrt6hQOnPRDL6xgV9CLwhv/ZFU=;
        b=d7BRlK/WT0K7ttVW6FYYt5Zb5MNDxgC9XjWBChLiilEawIRQ28XRjIPOgR3EehH3VE
         JShlWKUyP4y60DLbavuF+ZT8W/OK1o6RaEr8LWNkOR+H4m3eoErDC9AjbrXev5I0KL/Q
         WU3M9Lcsdlejnf20LgAe0d0ifCv5IL5UXgTMwyuoUrRYZ3cSWSWmvBcJl4dwm2lc6YXl
         jz8BbAy3a0lSxWolkBoCPjSfJaTXo+5oB0bkafbZur5CgOCT6rsCHPmSoivPwZShaMgE
         QabMqtKuHJ4vBUmoMWZ+3iBX8IzNO/VcglZ/y0pbhtX69Kf0DfniFI3dyY8GhlL5MAe2
         HQ4Q==
X-Forwarded-Encrypted: i=1; AL+hErGe5Z48K9lwtouN9SosPe9ouIYtsOmy8cKg3SLqSLLSvqzk0Si+6m+LJXTCfAypz1arNL50@lists.linux.dev
X-Gm-Message-State: APuU4Z9+nSg1jKBAhPTH9f3XBffPmy6MCWUPAZEBzLEE18BpKrKiBMw+
	H34Tyq+t/6nApOKj0JwTIZaHoTUp72kVsYE1BroVMsbRmRfZZOvAaDCx
X-Gm-Gg: AZFdTZdmCC7kuJUyReyyZuReQFyTTCyoVJRP9YtJ1TF7NpcRdmEOu/Zi+tgSU8ApJy5
	hds6D0kdDjXH1mEetcnNkw239bEl8PyPs7cOASN+oZklE8imA0NQAspLhVtMInGmGztWgFMWojw
	W7stLi8mWSs8j3CtppdbvW3XSfTICJpyJkmFZ2TehGa9paXS561d2plfZSU7FKfPLpRpzjgkG7h
	epuBjgbbTMA86sqAJwquW7FDJbZuJbxbGjsCIkikfOpRWaVdOJewUwdLiOqwat9Z5iR14GvPSJy
	0+zH911drzUHKnTeS6UaY/LH/wQAn9eccbtb5f7CfKjZSeScYKwNN7frc/qVM5Jpo+jkp6LewT+
	IEH1BmiZKWYdKeXZY8Xfc7XRw5ShnDmNHFbcTq6l/GeVO2789RzR5bZVL2g4Tms7Apgm6Y/quK3
	7o6NPlmdFDi7CI1DLWkkb7Z8Rw3Y3P6M+vhJ0uu0VTv3MqSy1tAycdp3Vm8pNzIyLHwcu1uJ2nK
	d/0fWqW5rwvSD1WmJL6Oxjcror+ARpzynK4kF4xW362Q70jxFPW6I8IFuicCjlq7HLoNnI2gcwM
	yTJNstRQhUBiRUM5yfMTnakQSA==
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr640811685e9.12.1796047827717;
        Mon, 30 Nov 2026 06:10:27 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm64856455f8f.42.2026.11.30.06.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:10:27 -0800 (PST)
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
 boundary=40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 15:10:22 +0100
Message-Id: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Andrey Albershteyn" <aalbersh@redhat.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
In-Reply-To: <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>

--40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> On 2026-11-29 03:42:33, koraynilay wrote:
>> Add documentation for the fileattr API.
>>=20
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>>  Documentation/filesystems/index.rst    |   1 +
>>  Documentation/filesystems/vfs.rst      |  19 +-
>>  include/uapi/linux/fs.h                |  28 +-
>>  4 files changed, 568 insertions(+), 10 deletions(-)
>>  create mode 100644 Documentation/filesystems/fileattr.rst
>>=20
>> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/file=
systems/fileattr.rst
>> new file mode 100644
>> index 000000000000..9e3515dc4517
>> --- /dev/null
>> +++ b/Documentation/filesystems/fileattr.rst
>> @@ -0,0 +1,530 @@
>> +.. SPDX-License-Identifier: GPL-2.0
>> +
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +Fileattr API
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +Overview
>> +=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +The fileattr API provides a modern way (instead of the older
>> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query an=
d modify inode
>> +flags (like immutable and append-only).
>
> Note, there're man-pages for file_getattr()/file_setattr() merged
> for a next release [1] and [2]. The `struct file_attr` man page is
> already merged in 6.20 [3].

Ah yes thanks, I was indeed modifying those files to add the masks.
(But I'll probably finish those after having the actual code and doc
finished)

> I think it worth referencing these and maybe focus this doc more on
> internals?

Yes, I'll update the doc to reference these.
Should I keep the doc with only stuff that isn't/won't be in the
manpages or have *some* things duplicated?

Thanks,
koraynilay

> 1: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=
=3Df73700438c6cdbe80a28619dbc3f41708e339247
> 2: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=
=3De5a0a8c70331002298f070920e18ee0ffbcdad32
> 3: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=
=3D8afa46e2ada9331c44d91026f1214b8ad4c1cfaf

--40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw2DzgAKCRDmj22qf5IG
XPkKAQCcjdasfVEIB4YKnWlcoM315VQODERaJHEjPQkkB8ZEnQD/XtOjeyiq/+XB
6HfbsLKfJybMfcGcOb0wAQEWdqTx+QE=
=98qi
-----END PGP SIGNATURE-----

--40e550140d2796a40bf64b7eaf0271d142da0b3f91106c73716195513c34--
