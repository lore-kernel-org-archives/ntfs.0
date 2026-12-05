Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513976;
	b=ufNXV4x9phtdKF7TG7OmWo/eRbk0rHKx75qfxTfMo658BP9c2xNVLINFCJ+kBLwLt0Ya
	 J6lRz22OBix0x1Sm4HpSv3fAofHP7JK2+YelPOvOqAnjnZt4922pK6q1vkxgs8cSz9r5q
	 pWRR0tSQFAg5+F9HJ3pLEb8D09CM2OHXNM11JpXyZGj+Ms36j8jmUAJg7Wv4PaTN6U7dU
	 y/UFrMia5Is6XDSSlhTE4emI1OvH7zldzw9gddBYfGm4a6lv21YaQmfze/p3ipZNXrnT4
	 Iawk15mKbAvLFM/g5OOnrTA9Nwtf42+sYCq7XpNOqpewAxbnpDpg59B3MbsW02dDKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
	b=Bd8X7CQ4bk5TsOJSwBFBb56RS3Y/c/kuAfH5I2xAuZDvdzErmJFIf/bMcKlir/PwQi96
	 3oODHxsJQqnvW1p3v7SP6/zScpaf3jYX3akx8UiQrky1vUHHS45apiaDtoMvJp3N3Jp8l
	 NHX/UN51Mr1r7eNea0WKUWGRl6qcIc+8ujQS3Be4w5n9QsCmqkRl5qvxmsPcaWxOGDkV4
	 DkMXZE4rHD3OW5xR8PFQP5CLn/CkJchAhwiHto21cCauCNqp7yyKEHU+R/1sd++9A930e
	 eH4Y5xxOCieg6TaF1q3mXAD0MydYN/XlWhZlc44W1z6xhirl0mfBRmzi5i3g/CPAffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bw5tPp/I";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22773606A332
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 23:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22773606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw5tPp/I
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so18556385e9.2
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 15:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513974; x=1797118774; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=Bw5tPp/IhLVXImOS8mWDKUD0CYJrYucGNonrEb1lZgfefwNnVuVMxpsP5HV1GaiHgc
         JfZjUz8/sln934DgsOr9WEi5rVu84RaeyLX2kvTlnk/lR4zb9IWSHs+934NRrCvoXYaq
         xwy7LO4TZGFKZ26PwTvIktaKQRmPAGohYhXnPFbvhQfo6m6UPMcKigtr2qoB76zxMg9l
         B3yD7uJDMSlVaABfvm7R2LyZvMQQom2EPZbfEfteWRGIGn8PWYaYiJ8JgWEpmkU6yeES
         aPxejFYOH24TwMCj0543g58/AsL4IKRTAv/oaw0mENkvwK2qVzWhx6diG/pOjd2vhKgS
         XCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513974; x=1797118774;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=Cynk8dnI82gOq4Wiz4QHCQoRSV05zUXmDMqPNbkyQ3mboBXSd5CLGiM3wG5xl8lBbA
         p0AvUwavWaCc+lb22FIyAPIcmdL9P3+CmAPJrF/8Ru2cBw44Iu9VQuVnwFazaA58AgYl
         kAtLysswCC1MqX2bYaz5eqI745Rb6Fo7NDGMe05iE9X7RBBsPvkMA9FjVz00VhnZmSKR
         yf1CupE/yob+xls+UP+SGeZ+SAQmft1aDv+VboNA4wXits4HcWbj6/81Y3JWmYa9MEcD
         ANpqw8FEfArrTy2dmG+JukukxiP4G1xooPk7kj6AlyOb0dUclJteBmXHnqcFi3+exupP
         V3tA==
X-Forwarded-Encrypted: i=1; AL+hErFGa5e1Z988TV6LnSb7O4K9JDf4qKkZShHY2bNBl35xD/J05DE39L48PvUWId3QjVHFd4AJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9/jP6z1l0cp884VopRh9/m9cUiAH3S4QtxnpB/d9QQedYJ51eV
	O0kRZrLX5mhVRnKDW3ygBA/ryQU8D4h25ggS8YA0p3Pxwq5fQ6veKtwp
X-Gm-Gg: AZFdTZd5TONrOhalL1JmuWV+AUHGG2NOoDlZ0+XNq93Mw25yRbc47KMV1OkTzGUzM6u
	xC0YOqPZEDMC52yj2m5tKrrErm7fNTqysNUv79HlfEIgd+3rjxMVxZTQnd53bZj0fKBzVBqs8fV
	Re5tKvv+mTmlj9Xkz2y2iMCyMKN7XGGhsF4kPRiWjQKEmGL+R3B4pxpeWoi0kqmHAMtTXovGSEt
	wSPUJwDJlcS3KGuXWUeWH/Cn0qhNL8VWH00PjxbeLnj5OsenEulbsdoxxlpb3qANv8D5Gqig56G
	rS5vjFdEAbo1HPaSGSFX/1DvM/hvyvEqkqDIb+i/I33WGjwvBxGy9bbj9mF0IFak+diuUEEmZNs
	rz61G0wH/0rLSUnyhGzzVDXv4Fe48S9Eutf/CAHK83I3yaePDFGnDRO1f1VDi7XUhlA7+K1zmxY
	ZGVNmy4atAyGmprjgv+DzdQcya79hte3DRlAlX25Nioayk8/PMzsM79cowOs9Rcm4+fv6PWPGB3
	/kkZ+XAnBEi79UZOzbv68K7f7FNmfXb7SpFtBhji6PnKzLI6pTFiZPPh0fDqJ167YyLwS9GvA8n
	gXhqbmpk9eb2Xym2jLj2z1GZuw==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr126003965e9.5.1796513974425;
        Sat, 05 Dec 2026 15:39:34 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm305683235e9.1.2026.12.05.15.39.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:39:33 -0800 (PST)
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
 boundary=e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 00:39:32 +0100
Message-Id: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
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
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
In-Reply-To: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Move FILE_ATTR_SIZE_* constants from the user-facing
>> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>
>> Move old flags preservation from vfs_fileattr_set() to a dedicated
>> helper in preparation for the addition of masks to the fileattr API.
>
> This is a combination of two very random unrelated things so no.
Fair.
> Please move the move of flags to the definition of VER1 unless
> you have a good reason otherwise.
Yeah, I did it like this because the robot suggested it and I thought it
was a fine since it's a preparatory patch.
(Moved the SIZE changes to the uapi patch now)

>
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 26 +++++++++++++++++---------
>>  include/linux/fileattr.h |  4 ++++
>>  include/uapi/linux/fs.h  |  3 ---
>>  3 files changed, 21 insertions(+), 12 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index cc1621d3b710..77e2f1bc22ad 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr=
 *fa,
>>         return 0;
>>  }
>>
>> +static void fileattr_set_preserve(struct file_kattr *fa,
>> +                                 const struct file_kattr *old_ma)
>> +{
>> +       if (fa->flags_valid) {
>> +               /* FS_IOC_SETFLAGS */
>> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
>> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       } else {
>> +               /* FS_IOC_FSSETXATTR or file_setattr */
>> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +       }
>> +}
>> +
>
>
> Excellent way to make the code more readable and break into
Nice.
> understandable pieces but this non trivial helpers needs a comment to
> explain what it does, similar to the not trivial comment that you added
> above FSX_COMMON.
Ah yeah, makes sense.

Thanks,
koraynilay
>
> Thanks,
> Amir.
>
>>  /*
>>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values a=
nd reject
>>   * any invalid configurations.
>> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>                 goto out;
>>
>>         /* initialize missing bits from old_ma */
>> -       if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -               fa->fsx_projid =3D old_ma.fsx_projid;
>> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -       } else {
>> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -       }
>> +       fileattr_set_preserve(fa, &old_ma);
>>
>>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>>         if (err)
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 79371aa93a61..d9e89e171f3e 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,6 +3,10 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> +/* Version UAPI's struct file_attr based on size */
>> +#define FILE_ATTR_SIZE_VER0 24
>> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> +
>>  /*
>>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>>   * flavor. They must NOT include flags that are read-write via one API =
flavor
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index a13c7b32a1bd..f77e2b929f6d 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -240,9 +240,6 @@ struct file_attr {
>>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>>  };
>>
>> -#define FILE_ATTR_SIZE_VER0 24
>> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> -
>>  /*
>>   * Flags for the fsx_xflags field
>>   */
>> --
>> 2.56.1.dirty
>>



--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSgtAAKCRDmj22qf5IG
XDYOAPkBPXI0PWeTIstR5LukrbDqlt1u4Y1wuWf91gALvX+/2wD/Qt29J/xGsQcS
k4UaLw2CA78FqEKISZiwpCtx1OGgBQA=
=1JoT
-----END PGP SIGNATURE-----

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc--
