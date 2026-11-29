Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958631;
	b=s9oFjlrBoU9s3K6EK6cyJHXqWdXMXv3JTCw1sUV3ELqV0hhkk13fvxB2fEL+fbTQhoeQ
	 RW4uF45LODLL/quOrOpLqs1SXw4ZTBxogWX4NiXX0AGnzuttfWQqnQTUjgM+ezepsNKoc
	 VrYTmaEgCIRE/K1pCwJ5ZTJqNIQYWgVG+sBhNEaYYLzuhDIDDPkEA6O7ko3lVnMqrOKaa
	 oA7cmoyyCZUa/kQ+iXbF9Hm8GMlbDruQOByeAOf5XdAKGajiz6lW7GPgMF3nYctLxvsip
	 lFR0D5KnYuRuAdLlKqrSfDlnT9glwEtgBy6lGOvMxg1cEHOKySNYEUHsCq78BCf0krw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
	b=Xgq+T19wu2d06bwhf3mUJMP3ToUbBbf/41CefN/vMtDH2Hxv8FSzc+oRyfa7gZTVxwxj
	 J8hYTk/QG+JETlGmhpY7VKOQ8pdyRDiDAEdrciPNylU7f+Ez3MD6pC+x5kGk21p/azGrr
	 SdRWxWXQ9D9lL0Jo1kLN5EIp1RlcRV+cnXlZ6XKEUSZ7nEnbBtnSJXmxw41FOmQDcKY3J
	 I22TS0bzeKPnpu8sNZxiGeV78JyBg23buCPUECbaU2RPFopbsllMHeTKFrmbs0nnnG1iH
	 329QaLesgbVKVQjX3y/KFJdXQxfPuwQuQqza9j534rpRi8ygXKqSd4hvmlUjhnb304A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCGdbyRg;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5D6606A333
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 13:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCGdbyRg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so6306969f8f.3
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 05:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958629; x=1796563429; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
        b=PCGdbyRgkWcEUU7U4xyrzkgIXxufix3XWNeC89YizeINrGAbBF5wKYbYK184CE4jyV
         XMtqiQ21ZZFOrg/F+w4Nfr0FLVTHbq9PYATb3rPmL9iBZhi1gEhhfLB7ItGSGCkVYGqK
         cgCUG2nK2zIFDaWsS0woopos7dxdDTg38YjUIhIDTDckv37GgWO9dqAdTzEDD0ZZHQ0X
         3RyVkgfYyD1uP8GgaDtX5M3J1GGCUakfrmFOb2szfvhbZyEYBgYjq4YYUWA1esN3LRxi
         aaa+gN6iviUFuxspf3f15j8qmOOhVx89fzjU4RNCGIDTKsAj/1RmQPqqSZYC/aF5St2h
         DbYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958629; x=1796563429;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
        b=kGISiRpzUdlLwKviFc3k+PAflZiYHk/p8uPI3/EGkgOGJMKqTvoSkrgHcbjQV06LBh
         ZDeWHqQNjAT56fmqkxiz/lSoYPEOxb09jw/0Z8vEvx29b0Qai6KSoP9phNc/57AUUlOy
         9uFTVDJO0vCUHqsD750UmmKSmq89qzYbfo8ndGuLkvZhmowGSfjFDGJlsF1Yn9x2QHyO
         ivd87piAI3PP3ck+MQLl7eOWS5aDuWnnCYc0OzEu2yyR1FtDjLiCUCjZTWL5nbZ1QBAx
         FLTQk6iTCMJEALdgCyvh6kNNyHV2S/v0rZjWqOijyHJd2ZgWGml+yFlRBGMCX3/HXrjr
         cyPg==
X-Forwarded-Encrypted: i=1; AL+hErEb+IoJiMi+THgPIfNPuoCC6gSTIbsktzJ0LxkSVReObpfetVkLDuiFPBWXKyPNlubAItNs@lists.linux.dev
X-Gm-Message-State: APuU4Z9gqATjoRHVDRY4MRql3I+Oi0mhEc1gtZpUMZvVBHr7qHGRrUVV
	srmXKoWIXKyoTlAehbmrBDoFuo2H1uT6BJdO4tbi7+TyVYYDfqLSMZ9I
X-Gm-Gg: AZFdTZfYqsDWgUCucb52246YZ6J939uvBAJ1FXvtpwhG287hAg8Zki1QdyA6jI8bQC0
	ncD8GxC6YxJLIppFM4sRUYCi1tZluYNDIfKvxMJ9s2upuUucGwoXlmDbo3HQ2+gtHf6r5M0E5vX
	HtMRNOk/cXsq9S+hqU/gJs4FIPT14lJX7/0xrYLKu3WZZ1gsEa7PX3n1d8lHQCEncj8BJV6PXcN
	Dlz6hLRvJn6FVHOUvw43ZVDmG4Zd9lqDJIKdpYjfhnW7KUMDZmMcGecfUB6bjVALlDrKDce6dgR
	+l7lRYVzhNswx9xupy7zsBjAQCpoGIihOKxR3eHnj3rcQ8nN2vFQNpfpB999B5TUuMK7/X55LN4
	MreSKEessJg9ngDxdb6CsmeUuoC2Lzsxyd4MPKl+ro8R4Vt09iO6L0CmfCa8jzTLZ6LbrJF4u0v
	QVOeLJvJalGPnUgewng7gVRPuUzpooFHWSOkaajDUBCKN3+te7m4CWx80F1eT8ifpkp6hOzquiq
	k1y8bf0nIQ+n7an3KM7Vbi0H4B2vsZhjVJGPohTSSZ7tDi4DYTj0iYNiylUXJayoW6Skvw11SJ3
	5EME9qoKPP2bmgMazQSq40qYAg==
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr52894425f8f.46.1795958628541;
        Sun, 29 Nov 2026 05:23:48 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm64290957f8f.59.2026.11.29.05.23.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:23:47 -0800 (PST)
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
 boundary=43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 14:23:46 +0100
Message-Id: <DN7Q76TPTKBC.1P3H8EP9407PO@gmail.com>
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
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-2-koray.fra@gmail.com>
 <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
In-Reply-To: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>

--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 10:32 AM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
>> in the main body of vfs_fileattr_set().
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks.

> A note about RVB/S-o-b order.
> This is not a rule and not universally followed practice, but for me
> S-o-b is signing the entire contact of the commit body and commit
> message above the S-o-b which includes the RVB collected by you.
>
> If this was a standalone patch and Christian would be picking it up
> to vfs tree based on our RVB, the history records will show
> S-o-b: koraynilay
> RVB: aalbersh
> RVB: amir73il
> S-o-b: brauner
>
> But if you posted v4 first and Christian would pick the series later
> history records would show
>
> RVB: aalbersh
> RVB: amir73il
> S-o-b: koraynilay
> S-o-b: brauner
>
> I think this is a more accurate representation of the change record.

That makes sense, I was indeed unsure on how to order them.

> This is definitely not critical at all, but since you are developing your
> developer SKILLs, I thought this was worth mentioning.
>
> And also if it was not clear:
> - You never need to post another revision of a patch set if all that
>   changed in RVBs. This is something that the maintainers pick up when
>   applying the patch set
> - Please take care to carry RVBs yourself in following revisions, as
>   a sign for reviewers that nothing has changed since their last review
(Added yours now on my tree so I don't forget ahah)
> - Please do NOT remove RVB for minor changes!
>   This rule requires judgement and common sense and the definition of
>   "minor changes" may very well depend on the reviewer, so if unsure
>   you can ask, or better yet remove RVB and write in notes after ---
>   what changed since vX, so the re-review becomes less of a burden

Thanks.

koraynilay

> Thanks,
> Amir.
>
>> ---
>>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>>  1 file changed, 23 insertions(+), 22 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 833e03810b24..40d6518f1d8e 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>>
>>         inode_lock(inode);
>>         err =3D vfs_fileattr_get(dentry, &old_ma);
>> -       if (!err) {
>> -               /* initialize missing bits from old_ma */
>> -               if (fa->flags_valid) {
>> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLA=
G_COMMON;
>> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -                       fa->fsx_projid =3D old_ma.fsx_projid;
>> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -               } else {
>> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -               }
>> -
>> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
>> -               if (err)
>> -                       goto out;
>> -               err =3D security_inode_file_setattr(dentry, fa);
>> -               if (err)
>> -                       goto out;
>> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
>> -               if (err)
>> -                       goto out;
>> -               fsnotify_xattr(dentry);
>> +       if (err)
>> +               goto out;
>> +
>> +       /* initialize missing bits from old_ma */
>> +       if (fa->flags_valid) {
>> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON=
;
>> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> +               fa->fsx_projid =3D old_ma.fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> +       } else {
>> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>>         }
>>
>> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
>> +       if (err)
>> +               goto out;
>> +       err =3D security_inode_file_setattr(dentry, fa);
>> +       if (err)
>> +               goto out;
>> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
>> +       if (err)
>> +               goto out;
>> +       fsnotify_xattr(dentry);
>> +
>>  out:
>>         inode_unlock(inode);
>>         return err;
>> --
>> 2.56.0
>>



--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawwnYgAKCRDmj22qf5IG
XC2lAQC8sjO2+3RVrVwxqXBqYPDycPhJJOs76ftrtj8C7kYhOgD+N22fSHi8SL/+
/WVxi1icq8/+B1DM2RWVmn9v6Ryzlgw=
=wsyt
-----END PGP SIGNATURE-----

--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2--
