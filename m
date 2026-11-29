Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944742;
	b=jG2/bEbNOZHhMIsFEgj8jCQoEcXo/Av2Aepokh4of6KVbSw6ub1IbJJuz5DYa9aV9aId
	 ftCoaBs/a86pEH6hYLyhWrb05LJk6e4Q5HlOLb9qr7DvZV1uY84Ly8ETw3ggcEOg11RZc
	 aUq9/yZ6MCT7V4XsUs25lAAxlohEjhXntzFAJzAxpNV7uOdWSe3Z6olLkWKNnpR8cWxX3
	 lVDZtPajA6nkEBKgRf/F+inRti/M95E8Ixypi51lkdvB0zO+SdSjL1xasAozvkPdSdrwQ
	 /qrX6SMXOSJl5I1ajRE39tQpV5RW81oZtSLB3aob8wvEs/b3Ww4ad35kO10TltSlKQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=YYAVm2QXbGl6eg+milhKSfw4DTuGMHW+RRJQS2JLzHbGlLFV3KBte/ybkvQ3pGMyk/5q
	 GNyzPwh6lA/5lMBqc8VWm+Tx7StdWXeyEpn3f+U/dKJt8kTU7961z32vFbpCa+64Uxu4M
	 FdXZ1M7i7Rui/p13awQbYrCGsME9G8KnijVsuhzUjlIe/+w4kyKMl4OxjpKWN5/Bc5C7E
	 g4z/O8AafELGX2RM6ntp2kgzaP2eKI1pcHVsQ7utoTgE/BVCNkfWUH7SoOX7qZxTZma1r
	 AtyM4j+svjbcsSD4xGE+T46P0UYj/Gb07GZcjh8270npO6VBHItOqQoGVD6L6XIStHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aA1euXdh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EC5606A32A
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EC5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aA1euXdh
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso12491239a12.1
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=VHKfiaxKCteh/iokPS2PSWU4AlKKdbVpN5V0923rEmMJh/tXudNuL5NxoELEPGY/ZF
         FAFZ6l6730UlYd7aVdHfLsoAenJEGUeVOlqLf+HLNDHtB/NwYJWgeKXgum1MGj9z/LYp
         wQFuTY/cr0W2WO+4+ehh0vn+DA1FCpOQVXRJtoPbetW12Fnc2M3c/86tbu/nPh9icYSI
         QAtIqwajrWpr5f2aY824mZ5mqnZ3hMGA4/rsCudFFSP0qfSE2pv7dIPABLqGjz9BaAx/
         DGZNbgiTNtTOncXD31Xt2HOeIDmsYALHDySTXqo3cCJP+ps1MquVAPfHKi6KWUtqq+kA
         fLfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=3Z2Q4Z/bmKcw6yPPRV8CKSbsLTg4acwGOSvcbi04XBQ=;
        b=h/0NY0dqoORVnvnnD2IASsF0z40jaP6dAMesSx/m8f6ohF8JzJUJPd7La+c/Lrr/zG
         9Eo5cgwOAaDqrmEfUWP/y6XoD+MSEPwuSDRnaVRWaIWKUrUf4Fk4JfB11hwwstQihkiM
         /tco/+v54UxfRDo2HiRi77tbp86kEcTwxFBOdxeubC/8dwuPM7OOVkJ0mxOwhET0KyN9
         8VlpmFNRQpm6wHsXWXK4UdbhYJKvSKO789orqxGVo7uwltgHWtlW4WNtyjEp8eFIO4cZ
         SpijXiRVIBtqDgq9SGjjrbxrD42w7sV/zYFDNt0pXVJ8wCSHfwmTGWJcm3xhqZjoaTdL
         I+Bw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=aA1euXdhEEpB1b2K+Lrl7jihnqO54CWA267XPn88QJQYoyQW01d0KuEWDL80BabX08
         ABHRdtyeecIZSla4eBj7xQHmYBEkBt0YJHdqMLJbmFvt7bpVDxzvnHBPbP8YFRgFB9n+
         xgmkK6hGwYGaWLMcKeqa/kk6o8wq9b39fxt/dR93Kwetsvdo3rjjWX8GJPJF8LophEq/
         D2xJ8QX/2IHP8vTCAjvq4mGXuLpm723Y6aL0k4hfeDpCVUwv2grI4ntpkO4KtldHyCoc
         ivG2dUu8P1yeKpa89vNkm3YLQ1iJ4GgllAfZm++bty3BuSOwEDBOIkpyp40q1WCzhZNo
         rb4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=hsXYIUP2zEbpLBhWfPhQZbdubq3UaB1iKt44DDqDaUX7ypADjego3n+w30TWMkKpKf
         dN1P9wD+7MoaE0qAYTIrUxag1+OnvcGptLuTJ/P51UE4U66tHyZWOZ33tfvsrYihzMFs
         BhqQcCPz/aWZfVcsvgD9AdprlhZ+fgCtvV9ISPSumVGW6uqrEUqw3t3UYpujOGew5dqu
         C9Em/lJiml8r7cwhag46a/UNbbMkwSxp+gpeaXN/7Qp7WluY0o3QOCzNRGYiTGY4fiFg
         XsAl1+MrIbF8dCBFYl5RTUG44/6+cf4cDoOx9ZdrGEyXBmW69WpvqU8XnkBhtCt+WtVa
         06YA==
X-Forwarded-Encrypted: i=1; AL+hErFEg2XZuDEPh52mA3XFjdpng0Jt0sMOjuPe1+vwQOYI4T932nYasfNQBxk7NnKczf1lSG6+@lists.linux.dev
X-Gm-Message-State: APuU4Z/DOmFyiiGTIISlOvRb+5Lz2QWt759Syh2aFtnGxFxEwIloyjU5
	RYVlWywvyvzEAOF86iW3/XC2UqE7Co5F8D+jMe8+o1Vtjm/ils9QPSO/AonrmoNz2xr6jqOjDYT
	DsZtxygV142T202vzajZyqE3QrHJ5ka8=
X-Gm-Gg: AZFdTZfhvZH4F+GtsZ5+uR+T0VR14/83JDjz2Jsd3eqrjCuLB+5MuRWn3mpcmMGLjLa
	v2YyVz7ODjQ7iXh9ssB4yMMdYiH1DjPKaIqzBPb6efaiuDTIpOgncnuruGJ3KOd1ryTUhpkLVaV
	sQxj0SaVlO/V4Xeuj9mPoG3W4Xb7LcnvMjcj0/XIPpdiYsKYyYG5UpKepA0Fxse9Hq4K+3PS1w9
	JXCv97vNID/M01QPDZechBV1HEqT5ve6b98/033M5qIdAhZlGTmiP5tezQn7AX/WUPZlPTJDg+1
	6ix118R824nEyEsOcLfF9VL78e+TraC8w4LF3sVTpTQXFbL2gEfTMh86DfkZ0MlcFdglRVQ3T02
	BQXIpA16CDRLlvMTTrCBl7G3WVqfw+ULkFH+gt1A5dn0N20N0iGcUz9L1LVqyOjGlGYfsUw==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
