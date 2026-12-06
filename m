Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567389;
	b=voo9Sqr88m+ty4I30JYgS+W59A1DtpEpRNAbZ12GB0LdEnBWiwu1fjVUalcFUX+WvK9J
	 faZP9oGHfVI+SvW5NvXnyO123kDTIvQ2RS/YN4f2UE14at+7C/ngFvlPKPJK2lM9Xujbv
	 1JFU/AbviiGUZqd76c9oGTx5PfQT28jVxcryKsrbuV7uUE4XNMyqlpBJwMJdvJR6IITzS
	 txc5NB8gcMXH1ROsEFAMi1IO0+qehB410rj/+QkEuRp6jC2W1tXmSCEbWw71dnAuGqZNJ
	 s5ayjb/CpKKmkhh6pT2TYVBIOgcpaAJ1w3rllRmWDOZgPA65u0005NLGPP9XRa6W14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=DjKqPUPUJXAtCzzV8pMJFqZ0uOiJrtOJaXOmAJJ4ed8=;
	b=WdrBLnPfLQWC1bc/YJbM4mMFylkh7+xPtuaiGKgpUudA5CKHuya6/gBJ3yjDU64H2H0Z
	 QE+xdEX6SyvailzsV8Vv8q3bPPAveoGYCzHSrX/d5+TNTWiFCbJ9XA+XT4J2d+whcQ+v6
	 AI7V4c+7dIhk2oNswnCiteq/QT3F0+k+q6aDzatiO4X9m4UrWvgCFIy59RRtVAvbqKjjW
	 5srDsA6zY1gpi9VrSfM18jZ5VQoJBOz7pYfzWKVh2/HbCgHaQckuzBryOC/YPIe0UDULU
	 RjiqrDgVMxvLc+izqEBm/0KK9iB/eWcwZIeExsXPFKN4LOsRoq5dfqKy4IkqkPMTnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7fNbNyI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88316606A31F
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88316606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7fNbNyI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1402013f8f.3
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567388; x=1797172188; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DjKqPUPUJXAtCzzV8pMJFqZ0uOiJrtOJaXOmAJJ4ed8=;
        b=Z7fNbNyI2fPWrabj/SAEiRuny8lKD+AGDOcXhlAYeMz4Lv84IOt0CwBe6+GHHJlBlA
         cyEp4dqoD/waXgnolSvYwzyrFdOkSpEw8FdBChALOooYwjJy452Geqms1r5/Y1/+mR39
         YtS1pI8RwP1o4aIm4bMOOUjGwRUcfe608+K50Qb/RTYYgidxPZpu2urJNdXWMXkI0SSJ
         3CKsJFEMOcyaNhsOMdxanCLax3s4JHOhuGIB5Zu7O3UAzOz3zH/iKCXHpIyl0+AQVHaF
         ybTgsbPIF7eNTxIpWlFTxwa0+R11SdPcsXVAI/Kxb5PLFNGMKZgQ7QQbeG+fuUlYoby0
         9X7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567388; x=1797172188;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DjKqPUPUJXAtCzzV8pMJFqZ0uOiJrtOJaXOmAJJ4ed8=;
        b=FKbP6VO+o1b0F4pu3Tv2A3CSZVtVQCRvP6yM/i0aETBggY1o8zWj9qksYGLgleqh4m
         5eohc2VS2TIZtMVbev8bv/htGooYy+uBEf6Ao4vB/RXZAY8HFULO9lUD6YJSroIPMJMK
         TpXIEOR2kqU4K4jJxPIubeL5bLdvdNeYev3MI4FHHOz3jZiAyfcAa43wZum6KifwZ1a3
         aiaPcSvouWeEVEBcPnIMvJ5sFOJwCSCQIt1VmKBvo3UI9X2f931v4VCuUBUz3jtWAUJ/
         +hidBKDmGKDDPsd51Q//KdSHB/VcumsGiXbELzFSWYIqL64huBIs3jjKN3ckosJKXEDp
         cSqA==
X-Forwarded-Encrypted: i=1; AL+hErGWTlXJg5hXZnH+hnVeEmbFXzsPSFvbL9z4qF59QY26qtV1m99GUErMHvL7whq5juITY5kS@lists.linux.dev
X-Gm-Message-State: AB4q+uGirtaG+1yp8VUVSKHvNmHC60s7hnYBoCgx33KmjqrvB5sXgInC
	8JGH3pxT2XLvBL7FT3F7PR20tWIyKNYZ2Jd82RevvbigGc/ZGlCCaM80
X-Gm-Gg: AZFdTZdBbDsn8UDwlOtURgIsSo6iyGsMh8RPQ8KzTpeJ0fhVv50YIDd+B8M5mEzp3td
	cdU9jvunwpF4Org8kwIZhC3XtEyrCqKt8ZePuLiL8vGuhPreYMs+BoygwK9S+0JytFe0mBzYNbq
	33/puSjwbv4zCPXq2JMMRkZyYCQSIt4yrvAYKWPnQgbLlTvEbWFfItGqWKXxQaEZE/M2dHjuNOk
	F+wPwzhynQFJ6XTNTMZz0uiUAiZQ3SWGE6pacIwKU2A+KlB9YII9rwX9aVGlQ3fIn+Gu5nnjezD
	mUcca75AUFu6g5mAJsNL9lW8HsdCBjUzgpMrbS6tqkv0FgHLEeFwoxzbdc0Zz1LPcNAIaxpO7E8
	HGTS2r0QRC3630dcPWa887R5HADbIKdMCLzl8lEV9San2P89b5Jla7ipalWcjf1XHYbSQyAUuvd
	lJtn3TY17z+Y1guBAt/5ra19dt+eh8BozS5sADkp7zA3LyYiC7olhMhgiEU8fSOI6PR16QiFxmv
	lSdVaCmXdrn/CtjbHokdOLzIGolSHbWT20/2BX3bBX3GnOmtR6rGZMHIVZiIL60Eg3GGeU6I5DE
	taGKdj9kWYwtAsNgjPZKYznG9w==
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr9927899f8f.19.1796567387740;
        Sun, 06 Dec 2026 06:29:47 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm16730155f8f.55.2026.12.06.06.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:29:46 -0800 (PST)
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
 boundary=c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:29:45 +0100
Message-Id: <DNDPZIXV4CRO.2OPATIGRVHH6L@gmail.com>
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
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
 <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
 <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
In-Reply-To: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>

--c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 3:12 PM CET, Amir Goldstein wrote:
> On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
>> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
>> >>
>> >
>> > fs: add initial implementation of xflags masks to fileattr API
>> >
>> > "initial implementation" is too vague, this patch implements
>> > the vfs parts of the fileattr mask api so just say so
>> >
>> >> Add read-write and read-only masks to the fileattr API to let
>> >
>> > to the vfs fileattr API, to avoid ambiguity
>> >
>> >> filesystems advertise their support for specific xflags, like
>> >> statx.stx_attributes_mask, and to let userspace specify only which
>> >> xflags it wants to change without needing a RMW cycle.
>> >>
>> >> The masks have the following semantics:
>> >> - read-write mask:
>> >>   * for filesystems: advertise which xflags they support changing
>> >>   * for userspace:   specify which xflags it wants to modify
>> >> - read-only mask:
>> >>   * for filesystems: advertise which xflags they support only reading
>> >>   * for userspace:   ignored
>> >>
>> >> And they should be filled according to the following:
>> >> - GET:
>> >>   each filesystem that wants to implement this new API fills the mask=
s
>> >>   according to its supported read-write and read-only xflags,
>> >>   then:
>> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk =
value;
>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and th=
e
>> >>     xflag value in the struct field;
>> >> - SET:
>> >>   userspace fills the rw_mask with the bits of the xflags it wants to
>> >>   change, then:
>> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_x=
flags;
>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and th=
en
>> >>     provides the value in the struct field; if the xflag bit is set t=
o 0
>> >>     instead and the value is 0, this informs the kernel to unset/clea=
r
>> >>     that value (if the value field is non-zero it should get rejected
>> >>     with -EINVAL).
>> >>
>> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mas=
ks
>> >> selectors to struct file_kattr, so we can know when a user of this AP=
I
>> >> (userspace or filesystem) supports them.
>> >>
>> >> To eventually make both non-masks and masks programs interact correct=
ly
>> >> with both non-masks and masks filesystems, add:
>> >> - fileattr_set_{from,to}_masks(): convert between non-masks
>> >>   read-modify-write API and masks API;
>> >> - fileattr_set_convert(): handles calling the above helpers as needed=
,
>> >>   then calls fileattr_set_preserve() if neither userspace nor filesys=
tem
>> >>   has masks.
>> >>
>> >> Note that this is only the initial internal VFS implementation: it
>> >
>> > Drop "initial"
>> >
>> >> doesn't include any changes to UAPI yet, nor does it include
>> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
>> >> project ID using masks.
>> >
>> > odd remark - user cannot set anything with masks yet.
>>
>> Should I remove this paragraph altogether or change it to something like
>> "Since we have no FS_XFLAG_PROJID yet, return changing it as
>> unsupported"? (or something else?)
>>
>
> I think removing it is fine. I don't see what value it adds.

Ok, I thought I had to say something about PROJID since it gets rejected
in this patch (because of course we don't have the flag yet).
I initially just wanted to remove the projid handling from this patch
without adding any special cases, but the bot advised on handling it
anyway (hence the return -EOPNOTSUPP for projid in set_to_masks()),
which makese sense so the code is "complete".

Thanks,
koraynilay

> Thanks,
> Amir.



--c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVxWQAKCRDmj22qf5IG
XIYRAPj4jdlzT0jhLD+BT+G8B7JkX+pVADnt5oyqPca426upAP9o86oMjkW/zkYm
/OI7aMHZdMOrRwWq+YEKKY6s+s/LAw==
=vUK6
-----END PGP SIGNATURE-----

--c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919--
