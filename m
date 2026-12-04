Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342886;
	b=mfhY8oiePvSzbmjLQZUZhKJWVCxQxvxkcHj8ZaJGaO4iLMH6CPOHkrkbaspkyjfSzgQL
	 6+7b9pIQrzJ6GSU4iX56LxleA7Wxuf6HFYW2Af9FYYFDOH6uwhDB0DQZ+aDEXj0Q8+Zu8
	 CVlNyM0d0gCYdx0lIjPoBJVhgIXOxCbZbIfYxMVHV7RKL0pwj3GI0/K5zCQwz58NjCcBT
	 i8Kesgutlsyl6+hqs91ddrUYCABeTvXNaBQMpfGnezvee3+A1bIs72AlzTzCjRYWYQUMH
	 2zlbzUMiortUG6R+K7nxCNpMJktcS0tAC0DgEsD5CfWRr7DfAjN8PCttIKlsTvNspqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=xvLIQjajPr+KoOVi4xorvcXmrJtrJ9CM6fejSu22d64=;
	b=CfemDO6iH2WAWy7d9BSnBYaAT5yUMA7VGMPC8WxUBJ5q58sjdNMGptSnxugY/R94vIxa
	 S1XesGLF5Lg1U38boBEkZ2HkEpQDxH0YifHGI2KMs8ZogxjDM4RFyNSrJzB4IfInXzOWn
	 m6Kb+NUE7tWf98MFh2A0boZc+8TKoiWZPH3VvFY4Ww2YS26jEwY3UMThJ51MZLIf1n++b
	 62GVWIeN65S3fhQptBUq6JTfhyY/NhkmGSgStLeT1+8k60tYBkHlmN7mj1ya1r7nit2DN
	 Voey1ZaIsXGCHoSOl9JrUgxlR57wPERPfney+l9atuXsUikAqtoq+kqdBuoUeWMUnZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYMGU7wC;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFCE606A32F
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 00:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFCE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYMGU7wC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so1461705e9.3
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 16:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342884; x=1796947684; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xvLIQjajPr+KoOVi4xorvcXmrJtrJ9CM6fejSu22d64=;
        b=EYMGU7wCiK318LTM5C/+VH0g12J3KUD7eSkimcpWfxQ4y7f6AYs0vJaoY152RpFxY6
         TXnSrIO07WL0Lf+jmAbP1QBjGCtCN+TWMLbBUCHHlgw4mVtcivPJSXPemsV1RJIbnGFU
         x1ncB82eobzPluUVIA2dhmR2DGPP/vkZYIOGi8xxhAb89HYMqvMVg0G60q7rEptb79ea
         DNPFX+1efWJ4nnHuPc5KxtconjBK0qmGWgUvL+UCeKmp21taM1dcN+DEqIDH22h8U4ak
         8eGxGalOgK4O3oobBGvcP/+6ZIjtjEe/xQz3gOZFhTR7JKApmUI8qh6JzPN5eaMkP8PF
         NsMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342884; x=1796947684;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xvLIQjajPr+KoOVi4xorvcXmrJtrJ9CM6fejSu22d64=;
        b=GFiKXYScLWsltS6c29uiPFJ9EZBqGWgbicyYX0AMe5zT99IIQInHqBFHjKMQZDX593
         vcCgPnHaBVgArLtk1sR1RozRDQN7Utr+kMr0iGcMJWY+1XJD8MXaDOpnSZd2JjeVkEHU
         fkqVpNSn2KgWxdKUa/2YEIjSoLLUz7C1ZIFrmTFcLaU7vArKwSOA+kkv3CKVKhYcdRJw
         t72ilBdPve5SdxLe0E7GWMZrRyok30BmHXxKL0Eeuf0YBfU4fQTBOf/cOajMVWnN9hfS
         JKuDp5DOi3JCNl5cBaEnaIPhZPqb0VyYLaYYphKQkLgAbRQOWQjjHlUUWHznR1o9SJZZ
         bdAg==
X-Forwarded-Encrypted: i=1; AL+hErEtwwqiruNpxm94+vjzEH3DCR1xZAGCJpfc2ac0RC46R6nCSzOFVhXdT99u8l5LgCwADtl+@lists.linux.dev
X-Gm-Message-State: APuU4Z++fibRIIM11HHmVLUSj2S8K7VlORybKCyjwum1tYVmyl5ueNf7
	+1dNn6sWZu2VqKm4pdzjAqybNlT3DWYK+Z2Lm5G2AJC6BeTslC8W0gTE
X-Gm-Gg: AZFdTZcSF2FfBcVC4G0wm7ilPsF2GeKZ9s6ukagV78WyubOxmSYrNMH+lL7c/jCI80M
	EWoqdzbNb5LTGrhOi5kswv8KaN3eHAw3ak5wD0bau7h9OxRcPKbVf1DCBM+FvpHsaZswjvfaM7j
	BAICkjQ4x9dZDUhyGTuxxJyR4QWj6TxDdpUyWqVuBk8UtIzHxV/J7XwktZJ2OFkWlDV/U9DJfD7
	kqBLvmxOVghb5e2TczzGl7guTIErZVMTg/hX7Bwy3JSsokkxbo4RRbnb300JmmSBTM7Kvbd7I02
	65ZgZW+Q8GwljV2rkikC06akPXMYbMLnAhyX+G8rEUGFjmGXyZC5EAslHEcr4R4SRokGVqvA//G
	84RHVRXKW/Rts3k2BzVBwoRd8WuWlgqm72+B+rZvo6ru3YCxZMhQVaf/MzIbsKL1QIh1/YMfV63
	b4xCfxa94OI5sgVN/bIJstmGvYl1nyxcnhNoTeYPxtZoI9ewAmpJRwxzGPeu//xBq0RbYNvK2qO
	Z0cmDA4T066zYmiBEeTmbbhEBaNwAUJqvzI7So3ThA18MwIX0fNIo6z6LWqo/WLqZmJ8qwU3kDC
	d+vXlm/qsp8iElhT7k73O7uaKQ==
X-Received: by 2002:a05:600c:3547:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bbeb8bbfd7mr4138495e9.20.1796342884228;
        Thu, 03 Dec 2026 16:08:04 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm9436845e9.0.2026.12.03.16.08.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:08:03 -0800 (PST)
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
 boundary=60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:07:58 +0100
Message-Id: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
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
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
In-Reply-To: <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>

--60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
>> > On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
>> >> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
>> >> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmai=
l.com> wrote:
>> >> >>>
>> >> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
>> >> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@g=
mail.com> wrote:
>> >> ...
>> >> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >
>> >> >>> > Still very much not happy about this section.
>> >> >>> > How about merging only some of it with with XFLAGS table above
>> >> >>> > For example:
>> >> >>> >
>> >> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode |=
 Flags mode  | Description and Constraints                           |
>> >> >>> > ...
>> >> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Ca=
se-insensitive lookups.                             |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Ca=
se not preserved in directory lookups.              |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | P=
roject ID value flag (VER1).                         |
>> >> >>> >> +|                                |            |        | Upda=
tes require ``init_user_ns``.                     |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Co=
mpressed file flag.                                 |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Enc=
rypted file flag (fscrypt). Read-only.             |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>>
>> >> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a colum=
n so we
>> >> >>
>> >> >> Yes.
>> >> >>
>> >> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) a=
nd have
>> >> >>> only 1 table instead of 2?
>> >> >>
>> >> >> One table, yes.
>> >> >> Writing all the flags there like this and their hex values:
>> >> >>
>> >> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
>> >> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
>> >> >>
>> >> >> I think it's just silly and has no place in this doc.
>> >> >
>> >> > Hmm, can you check how it looks? https://koraynilay.neocities.org/v=
fs-masks/fileattr
>> >> > (don't mind the unclear writing in the note above it, I haven't rea=
d it
>> >> > manually yet)
>> >
>> > In my eyes it is ugly, because it looks like a page from a spec, which
>> > is not what
>> > this doc is about, but I can get over it if it means so much to you.
>> >
>> > How exactly is this:
>> >
>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >  +------------------------+-----+-------+-----------------------------=
--------------------------+
>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> >
>> > Less informative than your expanded form?
>> >
>> > As a design/overview doc, what is missing to you when you read this?
>>
>> A way to see, at a glance, which flags already got converted to xflags
>> and which not.
>> While I like this because it's informative, thinking about it it would
>> be pretty useful for the
>> > Please document the rule that a filesystem should accept masks on set
>> > only after all of its writable FS_*_FL flags have xflag counterparts,
>> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
>> > EOPNOTSUPP. Until then, use get_only_masks.
>> part from the first email, so developers can see how many of their flags
>> need to be converted and decide if it's worth the effort or not.
>>
>> This way they don't have to grep around and still not be 100% sure (or
>> they just make their LLM generate a table like this).
>>
>> > As a design/overview doc
>> Personally I don't mind if it's in this exact doc or not, but if not,
>> where would we put it?
>>
>> (I am also totally fine with keeping 1 general table like this
>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >  +------------------------+-----+-------+-----------------------------=
--------------------------+
>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> and have the table with only the conversions by itself (like in this
>> patch).)
>>
>
> We are talking past each other.
>
> I didn't mean to remove any INFORMATION that you included in your
> docs, I just proposed a compact format for the same exact
> information that was in two bloated tables inside one compat
> table, so I ask again: what information is missing in the table
> format that I proposed?
>
>> >  | ``NOCOMP``       |   -   | RW  |  ....
>
> is a non converted old flag entry
>
>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>
> is a readonly converted flag
>
>> >   | ``BTIME``          | MRW | -  | Birth time.
>
> a masks only flag
>
> What information does it not describe that you want another table or more
> columns to describe?

Ah, I'm sorry, yeah I understand now, that makes sense.
Basically it's "concept" "xflag support" "flag support" and if someone
wants to see the actual macros they can just grep the concept string and
find both, right?

Thanks,
koraynilay

> Thanks,
> Amir.



--60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIEXgAKCRDmj22qf5IG
XA/CAP9KxHGBWzO8lIEUpj//6Um7zbWyE4lhZycdT8cflK741gEAvN6YA31xmFoB
MNYI1z2WRnK87DyAv07tS4H84RkxCAY=
=lSOO
-----END PGP SIGNATURE-----

--60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c--
