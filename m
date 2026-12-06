Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565648;
	b=gjH7GXFBuMdyQd0uh1cAltMfplUE8mribZsDL59d9AdVXTlpXvlyCmcanD+DYqUYGWnR
	 inEyJz1YyQip0xkQ/hpPryyZVsAf2BOSxXEOIdYrUTk7Ghw63PHTDE6Budij4rlDoiyB4
	 M0LYnehvFd+V5X/SMqVWOtQEEh9er5a3Cz4ztyt0aK1bB1HHNL+iIKcDXpUhrLCX8V7QX
	 ZbobocM56oyE3J20ahi9GgKBuTQQUzS3gtttjYgA+KoV131h8mdkBEjdnUwD8wTHY973/
	 byYkvrCQEaka1iqUHtBby3yNebKvzJFcUVNB6AbBSJaumVFSh8mZ7eoQ49215Q4G/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=wiB98XitgLRNAPJuyw/s8XBOsJdixDuXkQa3P5BCx6Y=;
	b=a7vFQsCO3cgCMhlOuoQUGz6hY8edphhIGvQRG0/dwdMJpossWI7qXZN9a7ooUjL3jinX
	 vUDHn4ne5wd60ItXdNjVxaFb+70iiaELDDQ9fuMdEBJDM3gbXmLSeRJe0qNb3wmE7ORd1
	 1W06PZzz/9TQ/wDDREvosVuNSxooLa6oG/J9WKLRJ44CfweCEbIQNWzcTx+Yrbg62of4o
	 rSju8BBFzsxgGSegYFcwT8uLKQQPCwy6vjB9cvDb0HlKjndOJaQUB7mLe/A6WfJot/ueK
	 Q2/mzOXV2F5WeWZR1HiehwhepQ+D8r9lRVGzZ2/HeERlVr7hZb5rTZ4EnBowjykGh/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLUCj3aG;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98339606A32F
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98339606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLUCj3aG
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1955707f8f.1
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565646; x=1797170446; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wiB98XitgLRNAPJuyw/s8XBOsJdixDuXkQa3P5BCx6Y=;
        b=RLUCj3aGoRG65jRCWw+NO7tfa8Sy8xrJXqSjj3UHqHxOwV4izR7JgiyN/4AR/Ll691
         gGN+D60J44HChKicJXZ/tpKR4MxdikwJXVokmNsLXIWQaNmLr4kSoBSge0DftX48qX18
         mHpi5AHwiIZ7ZcyqvubCxMGweESHF8fwlkCI8EHzzghMXCDIUwRryDb8jNl/h16Rijv0
         azlmjgrnX8cbEWWAVgSv3mo+IrlQD2U8xXRRsdmgHLn1AExcud/JA9W1oIy3VfC7EhPw
         DZNbJBK1h47CTB6+7vW73Xz7UJs2Oj9+4W6qMCX5uh/jptvGJFaId45aZEDDy0xZFHOK
         16Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565646; x=1797170446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wiB98XitgLRNAPJuyw/s8XBOsJdixDuXkQa3P5BCx6Y=;
        b=2wOXhRVfL0w6XheDJWdHN2oDkeW/aWWvFwUVuZdtrl9r9kYnXe8j0DC4e59mFOgCKk
         vA7/rrOWLyWwg59OtyicYD7xAaZ033cOaMm8BykFB+t4Nvmrfk9SMzQpyO0EJe6ye4y1
         Y8rCKWFvLRb5iFV+8f3M5HY2i6pWGioCie7usvHUSj+TgDYzbV259tTnNhg5Sg3rA6VE
         Z3rcqwr1SfAv6UCL6p6lacsXGFWEP341KJ2PLHN5LVblYH7QRPoZQAqkAOnsVIqvN546
         9T/q+T1xVm8JZAmXajqFI/xRXh1KlFv3rzG6Uh6A1tOwgk89io/mHVLNhgIIEALeX9V7
         EGDQ==
X-Forwarded-Encrypted: i=1; AL+hErHO3sMLjSDgNkuEL03sBr3mSGMSXERddnyWuQGlH/JMSuH4h7U2/l0rY0823kpAaZIWG0S9@lists.linux.dev
X-Gm-Message-State: AB4q+uE2ipwCTPHc+4todmOPmyXbYTjK93kB3tb5NIYk4zz66vSoHR0e
	wElzTspc+xGYKjuESOA7Ep+MwD5Jc/NH4js/LMCVM7KYAHu7aInFS5Kz
X-Gm-Gg: AZFdTZeWfSVWQ/OvbPe6MGmBx93yrtAdYIofR/RPoCKxdWRleZbsXmwZwhcJsgKkUPA
	SCJpbMFQpOfU01MrKHg9UDf4GxRpHg59eIEBpS+cbHkx1Es6Rw1VI8FompfsLfXiFB0SY0U9Ux4
	laNmWKAH7Jz2wsH/nsVWfa/a+pQxFcUUlyd9JX5OIOEBS4129NE/2VPhkFmZAE4IajCKOgBTL5D
	2b51l2prUv69THnu15xzTaPKjepczVuRw4sO1ShRzX7m4CjTmj+1W0+voTvRSBlkT6MBkbygqWF
	X2oorVq2SOknH3UHK5hK2eQim1dkvm0/fyAtCHmvFQ4L3HMpstkwhjricRzVOToy0Da2gXgTzUp
	pOf1a+UFU7Bp3W2wo9Q8p8O1dSnvXFz7bYgkq0koPffd2TUZ+bHS9WLzYH9LYyfkVxHpL+up4ra
	5jmI5daZ8nv9rjDqUhqnUnCJvW/LO1iu2O24hcufrVO6ENIsOeAmRZ77TLFAb1XHKMZnZ0ypRob
	LxvcJOE2+I8aSoIhWDntPS2WgYMGOhPEdWBf1UHTmwCXMDab1ZAnmOFkpvYXaQ2DD3mgGCCrkfX
	0iQ+17z6OxEnohqg5jlMafbBdw==
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4d1dcb0ce87mr15625169f8f.0.1796565645736;
        Sun, 06 Dec 2026 06:00:45 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm17760328f8f.52.2026.12.06.06.00.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:00:45 -0800 (PST)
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
 boundary=37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:00:43 +0100
Message-Id: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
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
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags
 and refactor projid check
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
In-Reply-To: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>

--37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> In preparation for the addition of masks to the fileattr API, switch
>> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
>> xflags and refactor project ID value check to be cleaner.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>>  1 file changed, 20 insertions(+), 10 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 77e2f1bc22ad..c1a0272f1a83 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
>> +static u32 xflags_to_flags(u32 xflags)
>> +{
>> +       struct file_kattr tmp =3D {};
>> +
>> +       fileattr_fill_xflags(&tmp, xflags);
>> +       return tmp.flags;
>> +}
>> +
>>  /**
>>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>>   * @dentry:    the object to retrieve from
>> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inod=
e,
>>                               const struct file_kattr *old_ma,
>>                               struct file_kattr *fa)
>>  {
>> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXA=
TTR_MASK;
>>         int err;
>>
>>         /*
>>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>>          * the relevant capability.
>>          */
>> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_F=
L) &&
>> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>>             !capable(CAP_LINUX_IMMUTABLE))
>>                 return -EPERM;
>>
>> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags=
);
>> +       err =3D fscrypt_prepare_setflags(inode,
>> +                                      xflags_to_flags(old_ma->fsx_xflag=
s),
>> +                                      xflags_to_flags(fa->fsx_xflags));
>
> Why is this needed?
> fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> VFS in all paths,
Right,
> including the masks conversions,
> and fscrypt only cares about a newly set CASEFOLD flag.
> I think this hunk can be dropped and xflags_to_flags() can be introduced
> in the patch that first needs it.

but wouldn't it be better to keep it for consistency, since from now on
set_prepare should only handle xflags, and not rely on the assumption
that flags is kept up to date?

Though since right now it is kept up to date in all paths, we would just
need to be careful in later patches and wait until fscrypt_prepare_setflags
is switched to xflags (?).

Thanks,
koraynilay

> With that changes you may add
>
> Reviewed-by: Amir Goldstein amir73il@gmail.com
>
> Thanks,
> Amir.



--37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVqiwAKCRDmj22qf5IG
XAkbAP9yy/wdxYJm8RL8AaSE3KCOqL4Ah+1xpSfp4UPHvrbPaQEAu+oPpP2rndCV
e+7naB19G6eAWh4P8XMBa6I8hi6owwc=
=N/UR
-----END PGP SIGNATURE-----

--37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44--
